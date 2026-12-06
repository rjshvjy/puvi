"""
Sign-in settings, who am I, and the user list (admins only).

GET  /api/auth/config     public: is sign-in required, and the Supabase project to sign in with
GET  /api/auth/me         the signed-in person (or null)
GET  /api/users           everyone allowed in, with role and last seen
POST /api/users           add a Gmail address with a role
POST /api/users/<id>      change name, role or active
"""
import re

from flask import Blueprint, jsonify, request

from db_utils import close_connection, get_db_connection
from utils.auth import ROLES, SUPABASE_ANON_KEY, SUPABASE_URL, auth_required, current_user

users_bp = Blueprint('users', __name__)

EMAIL_RE = re.compile(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')


def _row(r):
    return {'user_id': r[0], 'email': r[1], 'full_name': r[2], 'role': r[3], 'is_active': r[4],
            'created_by': r[5], 'created_at': r[6].isoformat() if r[6] else None,
            'last_seen_at': r[7].isoformat() if r[7] else None}


USER_COLS = "user_id, email, full_name, role, is_active, created_by, created_at, last_seen_at"


@users_bp.route('/api/auth/config', methods=['GET'])
def auth_config():
    return jsonify({'success': True, 'data': {
        'auth_required': auth_required(), 'supabase_url': SUPABASE_URL,
        'supabase_anon_key': SUPABASE_ANON_KEY, 'roles': list(ROLES)}})


@users_bp.route('/api/auth/me', methods=['GET'])
def auth_me():
    return jsonify({'success': True, 'data': current_user(), 'auth_required': auth_required()})


@users_bp.route('/api/users', methods=['GET'])
def list_users():
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        cur.execute(f"SELECT {USER_COLS} FROM app_users ORDER BY is_active DESC, lower(email)")
        return jsonify({'success': True, 'data': [_row(r) for r in cur.fetchall()]})
    finally:
        close_connection(conn, cur)


def _check(data, partial=False):
    role = data.get('role')
    if (role is not None or not partial) and role not in ROLES:
        raise ValueError(f"Role must be one of: {', '.join(ROLES)}")
    if not partial:
        email = (data.get('email') or '').strip().lower()
        if not EMAIL_RE.match(email):
            raise ValueError('Enter a valid email address')
        data['email'] = email


def _active_admins(cur, excluding=None):
    cur.execute("SELECT count(*) FROM app_users WHERE role = 'admin' AND is_active AND user_id <> %s",
                (excluding or 0,))
    return cur.fetchone()[0]


@users_bp.route('/api/users', methods=['POST'])
def add_user():
    data = dict(request.get_json(silent=True) or {})
    me = current_user()
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        _check(data)
        cur.execute("SELECT 1 FROM app_users WHERE lower(email) = %s", (data['email'],))
        if cur.fetchone():
            raise ValueError(f"{data['email']} is already on the list")
        cur.execute(f"""INSERT INTO app_users (email, full_name, role, created_by)
                        VALUES (%s, %s, %s, %s) RETURNING {USER_COLS}""",
                    (data['email'], (data.get('full_name') or '').strip() or None, data['role'],
                     me['email'] if me else None))
        row = _row(cur.fetchone())
        conn.commit()
        return jsonify({'success': True, 'data': row, 'message': f"{row['email']} can now sign in"}), 201
    except ValueError as e:
        conn.rollback()
        return jsonify({'success': False, 'error': str(e)}), 400
    finally:
        close_connection(conn, cur)


@users_bp.route('/api/users/<int:user_id>', methods=['POST'])
def update_user(user_id):
    data = dict(request.get_json(silent=True) or {})
    me = current_user()
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        _check(data, partial=True)
        cur.execute(f"SELECT {USER_COLS} FROM app_users WHERE user_id = %s", (user_id,))
        row = cur.fetchone()
        if not row:
            return jsonify({'success': False, 'error': 'No such user'}), 404
        old = _row(row)
        role = data.get('role', old['role'])
        active = bool(data['is_active']) if 'is_active' in data else old['is_active']
        # Never leave PUVI without an active admin, and never lock yourself out
        if old['role'] == 'admin' and old['is_active'] and (role != 'admin' or not active) \
                and _active_admins(cur, excluding=user_id) == 0:
            raise ValueError('PUVI needs at least one active admin. Make someone else admin first.')
        if me and me['user_id'] == user_id and (role != me['role'] or not active):
            raise ValueError('You cannot change your own role or switch yourself off.')
        cur.execute(f"""UPDATE app_users SET full_name = %s, role = %s, is_active = %s,
                               updated_by = %s, updated_at = now()
                        WHERE user_id = %s RETURNING {USER_COLS}""",
                    ((data.get('full_name', old['full_name']) or '').strip() or None, role, active,
                     me['email'] if me else None, user_id))
        new = _row(cur.fetchone())
        conn.commit()
        return jsonify({'success': True, 'data': new, 'message': 'Saved'})
    except ValueError as e:
        conn.rollback()
        return jsonify({'success': False, 'error': str(e)}), 400
    finally:
        close_connection(conn, cur)
