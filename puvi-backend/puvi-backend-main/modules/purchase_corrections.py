"""
Purchase entry page API: read one purchase with what may be done to it, and
correct it (edit within the edit window, reverse, cancel).

Who is acting, and with what powers, comes from the signed-in person. While
sign-in is switched off (PUVI_AUTH not 'on'), the caller still says who it is
(`user`) and whether it acts as admin (`is_admin`), as before.
"""
from datetime import date, datetime
from decimal import Decimal

from flask import Blueprint, jsonify, request

from db_utils import close_connection, get_db_connection
from modules.purchase import create_purchase
from utils.auth import current_user
from utils.corrections import CorrectionError
from utils.date_utils import integer_to_date
from utils.purchase_corrections import StockShortfall, correct_purchase, entry_view

purchase_corrections_bp = Blueprint('purchase_corrections', __name__)

DAY_FIELDS = ('purchase_date', 'production_date', 'correction_day')


def _plain(value, key=None):
    """JSON-safe copy: decimals to floats, timestamps to ISO, day numbers to DD-MM-YYYY."""
    if isinstance(value, dict):
        return {k: _plain(v, k) for k, v in value.items()}
    if isinstance(value, list):
        return [_plain(v) for v in value]
    if isinstance(value, Decimal):
        return float(value)
    if isinstance(value, (datetime, date)):
        return value.isoformat()
    if key in DAY_FIELDS and isinstance(value, int):
        return integer_to_date(value)
    return value


def _is_admin(value):
    return str(value).lower() in ('1', 'true', 'yes')


@purchase_corrections_bp.route('/api/purchases/<int:purchase_id>/entry', methods=['GET'])
def purchase_entry(purchase_id):
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        me = current_user()
        if me:
            view = entry_view(cur, purchase_id, role=me['role'], user=me['email'])
        else:
            view = entry_view(cur, purchase_id, is_admin=_is_admin(request.args.get('admin')))
        view['signed_in'] = me
        return jsonify({'success': True, 'data': _plain(view)})
    except CorrectionError as e:
        return jsonify({'success': False, 'error': str(e)}), 404
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500
    finally:
        close_connection(conn, cur)


@purchase_corrections_bp.route('/api/purchases/<int:purchase_id>/correct', methods=['POST'])
def purchase_correct(purchase_id):
    data = request.json or {}
    me = current_user()
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        result = correct_purchase(
            cur, purchase_id,
            action=data.get('action'),
            category=data.get('category'),
            reason=data.get('reason'),
            user=me['email'] if me else (data.get('user') or 'unknown'),
            replacement=data.get('replacement'),
            is_admin=_is_admin(data.get('is_admin')),
            create_purchase=create_purchase,
            role=me['role'] if me else None,
        )
        conn.commit()
        messages = {'edit': 'Purchase updated', 'reverse': 'Purchase reversed',
                    'cancel': 'Purchase cancelled'}
        return jsonify({'success': True, 'data': result, 'message': messages[result['action']]})
    except StockShortfall as e:
        conn.rollback()
        return jsonify({'success': False, 'error': str(e), 'shortfalls': e.shortfalls,
                        'dependants': _plain(e.dependants)}), 409
    except CorrectionError as e:
        conn.rollback()
        return jsonify({'success': False, 'error': str(e)}), 400
    except Exception as e:
        conn.rollback()
        return jsonify({'success': False, 'error': str(e)}), 500
    finally:
        close_connection(conn, cur)
