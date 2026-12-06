"""
The single stock record, read-only API.

GET /api/stock/lots       what is left of every lot, with who used it
GET /api/stock/reconcile  the stock record against the stock figures the
                          modules keep today (inventory table), item by item,
                          plus any lot used more than it held
POST /api/stock/sync      set the inventory table's stock figures from the
                          stock record (materials and bulk oil); modules do
                          this themselves on every entry, this is for catching
                          up figures that drifted before they did
"""
from decimal import Decimal

from flask import Blueprint, jsonify, request

from db_utils import close_connection, get_db_connection
from utils.date_utils import integer_to_date
from utils.stock_moves import sync_bulk_oil, sync_material

stock_ledger_bp = Blueprint('stock_ledger', __name__)


def _f(v):
    return float(v) if isinstance(v, Decimal) else v


LOT_LABEL_SQL = """
    SELECT l.item_kind, l.lot_table, l.lot_id, l.material_id, l.oil_type, l.sku_id,
           l.quantity_in, l.quantity_out, l.quantity_left,
           CASE l.lot_table
             WHEN 'purchase_items' THEN (SELECT p.traceable_code || ' (' || p.invoice_ref || ')'
                                         FROM purchase_items i JOIN purchases p USING (purchase_id)
                                         WHERE i.item_id = l.lot_id)
             WHEN 'batch' THEN (SELECT batch_code FROM batch WHERE batch_id = l.lot_id)
             WHEN 'blend' THEN (SELECT blend_code FROM blend_batches WHERE blend_id = l.lot_id)
             WHEN 'sku_production' THEN (SELECT production_code FROM sku_production WHERE production_id = l.lot_id)
           END AS lot_code,
           CASE l.item_kind
             WHEN 'material' THEN (SELECT material_name FROM materials WHERE material_id = l.material_id)
             WHEN 'sku' THEN (SELECT sku_code FROM sku_master WHERE sku_id = l.sku_id)
             ELSE l.oil_type
           END AS item_name
    FROM stock_lot_balances l
"""


@stock_ledger_bp.route('/api/stock/lots', methods=['GET'])
def stock_lots():
    kind = request.args.get('kind')
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        sql = LOT_LABEL_SQL + (" WHERE l.item_kind = %s" if kind else "") + \
            " ORDER BY l.item_kind, l.lot_table, l.lot_id"
        cur.execute(sql, (kind,) if kind else ())
        cols = [d[0] for d in cur.description]
        lots = [{k: _f(v) for k, v in zip(cols, r)} for r in cur.fetchall()]
        if request.args.get('with_uses'):
            for lot in lots:
                cur.execute("""SELECT movement_type, source_table, source_id, movement_day, -quantity
                               FROM stock_movements
                               WHERE item_kind = %s AND lot_table = %s AND lot_id = %s AND quantity < 0
                               ORDER BY movement_day DESC, source_id DESC""",
                            (lot['item_kind'], lot['lot_table'], lot['lot_id']))
                lot['uses'] = [{'type': t, 'source_table': st, 'source_id': sid,
                                'date': integer_to_date(day) if day else None, 'quantity': _f(q)}
                               for t, st, sid, day, q in cur.fetchall()]
        return jsonify({'success': True, 'data': lots, 'count': len(lots)})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500
    finally:
        close_connection(conn, cur)


@stock_ledger_bp.route('/api/stock/reconcile', methods=['GET'])
def stock_reconcile():
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        cur.execute("""
            WITH ledger AS (
                SELECT material_id, SUM(quantity) AS qty FROM stock_movements
                WHERE item_kind = 'material' GROUP BY material_id),
            kept AS (
                SELECT material_id, SUM(closing_stock) AS qty FROM inventory
                WHERE material_id IS NOT NULL GROUP BY material_id)
            SELECT COALESCE(l.material_id, k.material_id), m.material_name,
                   COALESCE(l.qty, 0), COALESCE(k.qty, 0)
            FROM ledger l FULL JOIN kept k ON k.material_id = l.material_id
            LEFT JOIN materials m ON m.material_id = COALESCE(l.material_id, k.material_id)
            ORDER BY 1""")
        materials = [{'material_id': mid, 'name': name, 'stock_record': _f(a), 'stock_figure': _f(b),
                      'difference': _f(Decimal(a) - Decimal(b))}
                     for mid, name, a, b in cur.fetchall()]

        cur.execute("""
            WITH ledger AS (
                SELECT COALESCE(oil_type, '(packed)') AS oil_type, SUM(quantity) AS qty
                FROM stock_movements WHERE item_kind = 'oil' AND oil_type IS NOT NULL GROUP BY 1),
            used_in_packing AS (
                SELECT COALESCE(b.oil_type, bl.result_oil_type) AS oil_type, SUM(-m.quantity) AS qty
                FROM stock_movements m
                LEFT JOIN batch b ON m.lot_table = 'batch' AND b.batch_id = m.lot_id
                LEFT JOIN blend_batches bl ON m.lot_table = 'blend' AND bl.blend_id = m.lot_id
                WHERE m.item_kind = 'oil' AND m.movement_type = 'packing_oil' GROUP BY 1),
            kept AS (
                SELECT oil_type, SUM(closing_stock) AS qty FROM inventory
                WHERE is_bulk_oil = true GROUP BY oil_type)
            SELECT COALESCE(l.oil_type, k.oil_type),
                   COALESCE(l.qty, 0) - COALESCE(p.qty, 0), COALESCE(k.qty, 0)
            FROM ledger l
            LEFT JOIN used_in_packing p ON p.oil_type = l.oil_type
            FULL JOIN kept k ON k.oil_type = l.oil_type
            ORDER BY 1""")
        oils = [{'oil_type': t, 'stock_record': _f(a), 'stock_figure': _f(b),
                 'difference': _f(Decimal(a) - Decimal(b))} for t, a, b in cur.fetchall()]

        cur.execute(LOT_LABEL_SQL + " WHERE l.quantity_left < 0 ORDER BY l.item_kind, l.lot_id")
        cols = [d[0] for d in cur.description]
        overdrawn = [{k: _f(v) for k, v in zip(cols, r)} for r in cur.fetchall()]

        mismatches = sum(1 for r in materials + oils if abs(r['difference']) > 0.01)
        return jsonify({'success': True, 'data': {
            'materials': materials, 'oils': oils, 'overdrawn_lots': overdrawn,
            'mismatches': mismatches}})
    except Exception as e:
        return jsonify({'success': False, 'error': str(e)}), 500
    finally:
        close_connection(conn, cur)


@stock_ledger_bp.route('/api/stock/sync', methods=['POST'])
def stock_sync():
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        cur.execute("""SELECT DISTINCT material_id FROM inventory
                       WHERE material_id IS NOT NULL AND COALESCE(source_type, '') <> 'purchase'""")
        materials = [r[0] for r in cur.fetchall()]
        for material_id in materials:
            sync_material(cur, material_id)
        sync_bulk_oil(cur)
        conn.commit()
        return jsonify({'success': True, 'data': {'materials_synced': len(materials)},
                        'message': 'Stock figures set from the stock record'})
    except Exception as e:
        conn.rollback()
        return jsonify({'success': False, 'error': str(e)}), 500
    finally:
        close_connection(conn, cur)
