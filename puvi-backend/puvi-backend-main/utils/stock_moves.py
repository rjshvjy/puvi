"""
Stock checks and deductions driven by the stock record (session 5, 06-12-2026).

Every module that takes stock (packing, blending, batches) asks here what is
left before it saves, and refuses with a clear list of shortages instead of
saving and leaving stock wrong. What is left is read from stock_movements /
stock_lot_balances (migration 004), which are built from the entries
themselves, so the answer is never stale.

The inventory table is still read by older screens, so after an entry is saved
its rows are set from the stock record (sync_material, sync_bulk_oil) rather
than adjusted by hand. That way they cannot drift again.

Lot names follow the stock record: oil lots are ('batch', batch_id) or
('blend', blend_id). Blending names them 'extraction' and 'blended'; use
oil_lot_table() to translate.
"""
from decimal import Decimal

EPS = Decimal('0.005')  # quantities are numeric(10,2)


class StockShort(Exception):
    """Raised before saving when stock is not there. shortfalls: list of dicts."""

    def __init__(self, shortfalls):
        self.shortfalls = shortfalls
        parts = [f"{s['item']}: need {s['needed']:g}, only {s['available']:g} left"
                 for s in shortfalls]
        super().__init__('Not enough stock. ' + '; '.join(parts))

    def payload(self):
        return {'success': False, 'error': str(self), 'shortfalls': self.shortfalls}


def _d(v):
    return Decimal(str(v or 0))


def oil_lot_table(source_type):
    """Blending's source names to the stock record's lot names."""
    return {'extraction': 'batch', 'batch': 'batch',
            'blended': 'blend', 'blend': 'blend'}.get(source_type)


def oil_lot_left(cur, lot_table, lot_id):
    cur.execute("""SELECT quantity_left FROM stock_lot_balances
                   WHERE item_kind = 'oil' AND lot_table = %s AND lot_id = %s""",
                (lot_table, lot_id))
    row = cur.fetchone()
    return _d(row[0]) if row else Decimal('0')


def material_left(cur, material_id):
    """Pooled stock of a raw or packing material (all lots together)."""
    cur.execute("""SELECT COALESCE(SUM(quantity), 0) FROM stock_movements
                   WHERE item_kind = 'material' AND material_id = %s""", (material_id,))
    return _d(cur.fetchone()[0])


def _lot_label(cur, lot_table, lot_id):
    if lot_table == 'batch':
        cur.execute("SELECT batch_code FROM batch WHERE batch_id = %s", (lot_id,))
    else:
        cur.execute("SELECT blend_code FROM blend_batches WHERE blend_id = %s", (lot_id,))
    row = cur.fetchone()
    return f"Oil {row[0]}" if row else f"Oil {lot_table} {lot_id}"


def _material_label(cur, material_id):
    cur.execute("SELECT material_name FROM materials WHERE material_id = %s", (material_id,))
    row = cur.fetchone()
    return row[0] if row else f"Material {material_id}"


def check_oil(cur, needs):
    """needs: iterable of (lot_table, lot_id, quantity). Same lot listed twice is added up.
    Returns the shortfalls (empty list when all is there)."""
    total = {}
    for lot_table, lot_id, qty in needs:
        if lot_table not in ('batch', 'blend'):
            raise ValueError(f"Unknown oil source '{lot_table}'")
        key = (lot_table, int(lot_id))
        total[key] = total.get(key, Decimal('0')) + _d(qty)
    out = []
    for (lot_table, lot_id), qty in total.items():
        left = oil_lot_left(cur, lot_table, lot_id)
        if qty - left > EPS:
            out.append({'kind': 'oil', 'lot_table': lot_table, 'lot_id': lot_id,
                        'item': _lot_label(cur, lot_table, lot_id),
                        'needed': float(qty), 'available': float(left)})
    return out


def check_materials(cur, needs):
    """needs: iterable of (material_id, quantity). Returns the shortfalls."""
    total = {}
    for material_id, qty in needs:
        total[int(material_id)] = total.get(int(material_id), Decimal('0')) + _d(qty)
    out = []
    for material_id, qty in total.items():
        left = material_left(cur, material_id)
        if qty - left > EPS:
            out.append({'kind': 'material', 'material_id': material_id,
                        'item': _material_label(cur, material_id),
                        'needed': float(qty), 'available': float(left)})
    return out


def require(shortfalls):
    if shortfalls:
        raise StockShort(shortfalls)


def oil_sources(cur, oil_type):
    """Oil lots of an oil type that still hold oil, oldest first (FIFO).
    A blend counts as its result oil type; an old blend without one counts
    for any oil type it contains."""
    cur.execute("""
        SELECT l.lot_table, l.lot_id,
               COALESCE(b.batch_code, bl.blend_code) AS code,
               COALESCE(b.traceable_code, bl.traceable_code) AS traceable_code,
               l.quantity_left,
               COALESCE(b.oil_cost_per_kg, bl.weighted_avg_cost, 0) AS cost,
               COALESCE(b.production_date, bl.blend_date) AS made_on
        FROM stock_lot_balances l
        LEFT JOIN batch b ON l.lot_table = 'batch' AND b.batch_id = l.lot_id
        LEFT JOIN blend_batches bl ON l.lot_table = 'blend' AND bl.blend_id = l.lot_id
        WHERE l.item_kind = 'oil' AND l.quantity_left > 0
          AND ((l.lot_table = 'batch' AND b.oil_type = %s)
            OR (l.lot_table = 'blend' AND (bl.result_oil_type = %s
                OR (bl.result_oil_type IS NULL AND EXISTS (
                    SELECT 1 FROM blend_batch_components c
                    WHERE c.blend_id = bl.blend_id AND c.oil_type = %s)))))
        ORDER BY made_on, l.lot_table, l.lot_id
    """, (oil_type, oil_type, oil_type))
    return [{'source_type': r[0], 'source_id': r[1], 'source_code': r[2],
             'traceable_code': r[3], 'available_qty': _d(r[4]),
             'oil_cost_per_kg': _d(r[5]), 'production_date': r[6]}
            for r in cur.fetchall()]


def sync_material(cur, material_id, used=None, day=None):
    """Set the material's inventory row from the stock record; add `used` to consumption."""
    left = material_left(cur, material_id)
    cur.execute("""
        UPDATE inventory SET closing_stock = %s,
               consumption = COALESCE(consumption, 0) + %s,
               last_updated = COALESCE(%s, last_updated)
        WHERE inventory_id = (SELECT max(inventory_id) FROM inventory
                              WHERE material_id = %s AND COALESCE(source_type, '') <> 'purchase')
    """, (float(left), float(_d(used)), day, material_id))
    return left


def sync_bulk_oil(cur, day=None):
    """Set the bulk oil rows of inventory from the stock record.
    Pooled batch oil: the newest 'extraction' row of each oil type holds what
    all live batches of that type have left (older rows of the type go to 0).
    Each 'blended' row holds what its blend has left (0 if the blend is gone)."""
    cur.execute("""
        WITH pool AS (
            SELECT oil_type, SUM(quantity_left) AS qty
            FROM stock_lot_balances WHERE item_kind = 'oil' AND lot_table = 'batch'
            GROUP BY oil_type),
        newest AS (
            SELECT oil_type, max(inventory_id) AS inventory_id FROM inventory
            WHERE is_bulk_oil = true AND source_type = 'extraction' AND material_id IS NULL
            GROUP BY oil_type)
        UPDATE inventory i
        SET closing_stock = CASE WHEN i.inventory_id = n.inventory_id
                                 THEN COALESCE(p.qty, 0) ELSE 0 END,
            last_updated = COALESCE(%s, i.last_updated)
        FROM newest n LEFT JOIN pool p ON p.oil_type = n.oil_type
        WHERE i.is_bulk_oil = true AND i.source_type = 'extraction'
          AND i.material_id IS NULL AND i.oil_type = n.oil_type
          AND i.closing_stock IS DISTINCT FROM
              (CASE WHEN i.inventory_id = n.inventory_id THEN COALESCE(p.qty, 0) ELSE 0 END)
    """, (day,))
    cur.execute("""
        UPDATE inventory i
        SET closing_stock = COALESCE((SELECT quantity_left FROM stock_lot_balances l
                                      WHERE l.item_kind = 'oil' AND l.lot_table = 'blend'
                                        AND l.lot_id = i.source_reference_id), 0),
            last_updated = COALESCE(%s, i.last_updated)
        WHERE i.is_bulk_oil = true AND i.source_type = 'blended'
          AND i.closing_stock IS DISTINCT FROM
              COALESCE((SELECT quantity_left FROM stock_lot_balances l
                        WHERE l.item_kind = 'oil' AND l.lot_table = 'blend'
                          AND l.lot_id = i.source_reference_id), 0)
    """, (day,))
