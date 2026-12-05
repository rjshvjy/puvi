"""
Cost flow: push a cost change on a batch down the production chain, through
the blends and packing runs that used its oil, using the single stock record
(the stock_movements view) to find who used what.

Owner's rule (05-12-2026, middle path, and 06-12-2026: bottles matter for
pricing): a cost change is carried into every blend and packing run made from
the oil, so the cost per bottle used for pricing is right. Only bottles
already sold are never re-costed: a packing run that has sold any bottles
keeps its cost, and its share goes to the cost-corrections line of the month
instead. Whether to recompute at all (same month as the original entry) is
decided by the caller.

Every change is written to cost_corrections with where it landed.
"""
from decimal import Decimal

from utils.corrections import _period

CENT = Decimal('0.01')
MAX_DEPTH = 10  # blends of blends; guards against a cycle in bad data


def D(value):
    return Decimal(str(value or 0))


def q2(value):
    return float(D(value).quantize(CENT))


def record(cur, ctx, treatment, amount, quantity, note, material_id=None, batch_id=None,
           affected=(None, None)):
    """One cost_corrections row. ctx: day, source_table, source_id, replacement_id, user."""
    cur.execute("""
        INSERT INTO cost_corrections
            (correction_day, period, source_table, source_id, replacement_id, material_id,
             batch_id, quantity, amount, treatment, note, created_by, affected_table, affected_id)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)""",
                (ctx['day'], _period(ctx['day']), ctx['source_table'], ctx['source_id'],
                 ctx.get('replacement_id'), material_id, batch_id, float(D(quantity)),
                 q2(amount), treatment, note, ctx.get('user'), affected[0], affected[1]))


def lot_left(cur, lot_table, lot_id):
    cur.execute("""SELECT COALESCE(quantity_left, 0) FROM stock_lot_balances
                   WHERE item_kind = 'oil' AND lot_table = %s AND lot_id = %s""", (lot_table, lot_id))
    row = cur.fetchone()
    return max(D(row[0]) if row else Decimal('0'), Decimal('0'))


def oil_consumers(cur, lot_table, lot_id):
    """(movement_type, source_id, quantity used) for every live use of an oil lot."""
    cur.execute("""
        SELECT movement_type, source_id, -SUM(quantity)
        FROM stock_movements
        WHERE item_kind = 'oil' AND lot_table = %s AND lot_id = %s AND quantity < 0
        GROUP BY movement_type, source_id ORDER BY source_id""", (lot_table, lot_id))
    return [(t, sid, D(qty)) for t, sid, qty in cur.fetchall()]


def bottles_sold(cur, production_id):
    cur.execute("""SELECT COALESCE(-SUM(quantity), 0) FROM stock_movements
                   WHERE item_kind = 'sku' AND lot_table = 'sku_production' AND lot_id = %s
                     AND movement_type = 'sale'""", (production_id,))
    return D(cur.fetchone()[0])


def _revalue_pool(cur, lot_table, lot_id, oil_type, amount):
    """Change the value of the bulk-oil stock row that holds this lot's unused oil."""
    if amount == 0:
        return
    if lot_table == 'batch':
        cur.execute("""SELECT inventory_id, closing_stock, weighted_avg_cost FROM inventory
                       WHERE material_id IS NULL AND is_bulk_oil = true AND source_type = 'extraction'
                         AND oil_type = %s ORDER BY inventory_id DESC LIMIT 1 FOR UPDATE""", (oil_type,))
    else:
        cur.execute("""SELECT inventory_id, closing_stock, weighted_avg_cost FROM inventory
                       WHERE is_bulk_oil = true AND source_type = 'blended' AND source_reference_id = %s
                       ORDER BY inventory_id DESC LIMIT 1 FOR UPDATE""", (lot_id,))
    pool = cur.fetchone()
    if pool and D(pool[1]) > 0:
        new_avg = max(Decimal('0'), (D(pool[1]) * D(pool[2]) + amount) / D(pool[1]))
        cur.execute("UPDATE inventory SET weighted_avg_cost = %s WHERE inventory_id = %s",
                    (q2(new_avg), pool[0]))


def _packing_run(cur, production_id, lot_table, lot_id, per_kg, qty, ctx, effects):
    amount = per_kg * qty
    cur.execute("SELECT production_code FROM sku_production WHERE production_id = %s", (production_id,))
    code = cur.fetchone()[0]
    sold = bottles_sold(cur, production_id)
    if sold > 0:
        record(cur, ctx, 'period_line', amount, qty,
               f"Packing run {code} has sold bottles; cost not rewritten",
               affected=('sku_production', production_id))
        effects.append({'treatment': 'period_line', 'packing_code': code, 'amount': q2(amount),
                        'period': _period(ctx['day'])})
        return
    source_type = 'batch' if lot_table == 'batch' else 'blend'
    cur.execute("""UPDATE sku_oil_allocation
                   SET oil_cost_per_kg = oil_cost_per_kg + %s, allocation_cost = allocation_cost + %s
                   WHERE production_id = %s AND source_type = %s AND source_id = %s""",
                (q2(per_kg), q2(amount), production_id, source_type, lot_id))
    cur.execute("""SELECT total_oil_quantity, oil_cost_total, total_production_cost, bottles_produced
                   FROM sku_production WHERE production_id = %s FOR UPDATE""", (production_id,))
    oil_qty, oil_total, total, bottles = cur.fetchone()
    new_oil_total = D(oil_total) + amount
    new_total = D(total) + amount
    weighted = new_oil_total / D(oil_qty) if D(oil_qty) > 0 else Decimal('0')
    per_bottle = new_total / D(bottles) if D(bottles) > 0 else Decimal('0')
    cur.execute("""UPDATE sku_production
                   SET oil_cost_total = %s, weighted_oil_cost = %s,
                       total_production_cost = %s, cost_per_bottle = %s
                   WHERE production_id = %s""",
                (q2(new_oil_total), q2(weighted), q2(new_total), q2(per_bottle), production_id))
    record(cur, ctx, 'recomputed', amount, qty, f"Packing run {code}: cost per bottle now {q2(per_bottle)}",
           affected=('sku_production', production_id))
    effects.append({'treatment': 'recomputed', 'packing_code': code, 'amount': q2(amount),
                    'cost_per_bottle': q2(per_bottle)})


def _oil_lot(cur, lot_table, lot_id, per_kg, ctx, effects, depth=0):
    """Carry a per-kg cost change on an oil lot into its unused stock and every user of it."""
    if depth > MAX_DEPTH or per_kg == 0:
        return
    if lot_table == 'batch':
        cur.execute("SELECT oil_type FROM batch WHERE batch_id = %s", (lot_id,))
    else:
        cur.execute("SELECT result_oil_type FROM blend_batches WHERE blend_id = %s", (lot_id,))
    oil_type = cur.fetchone()[0]
    _revalue_pool(cur, lot_table, lot_id, oil_type, per_kg * lot_left(cur, lot_table, lot_id))

    for movement_type, source_id, qty in oil_consumers(cur, lot_table, lot_id):
        if movement_type == 'blend_component':
            source_type = 'extraction' if lot_table == 'batch' else 'blended'
            cur.execute("""UPDATE blend_batch_components SET cost_per_unit = cost_per_unit + %s
                           WHERE blend_id = %s AND source_type = %s AND source_batch_id = %s""",
                        (q2(per_kg), source_id, source_type, lot_id))
            cur.execute("""SELECT blend_code, total_quantity, weighted_avg_cost FROM blend_batches
                           WHERE blend_id = %s FOR UPDATE""", (source_id,))
            code, total_qty, avg = cur.fetchone()
            amount = per_kg * qty
            blend_per_kg = amount / D(total_qty) if D(total_qty) > 0 else Decimal('0')
            cur.execute("UPDATE blend_batches SET weighted_avg_cost = %s WHERE blend_id = %s",
                        (q2(D(avg) + blend_per_kg), source_id))
            record(cur, ctx, 'recomputed', amount, qty, f"Blend {code}: cost per kg now {q2(D(avg) + blend_per_kg)}",
                   affected=('blend_batches', source_id))
            effects.append({'treatment': 'recomputed', 'blend_code': code, 'amount': q2(amount)})
            _oil_lot(cur, 'blend', source_id, blend_per_kg, ctx, effects, depth + 1)
        elif movement_type == 'packing_oil':
            _packing_run(cur, source_id, lot_table, lot_id, per_kg, qty, ctx, effects)


def propagate_batch_cost(cur, batch_id, amount, ctx, material_id=None, quantity=0):
    """
    Add `amount` (rupees, + or -) to a batch's cost and carry it through the
    oil's blends and packing runs. Returns the list of effects.
    """
    amount = D(amount)
    cur.execute("""SELECT batch_code, oil_yield, total_production_cost, net_oil_cost
                   FROM batch WHERE batch_id = %s FOR UPDATE""", (batch_id,))
    code, oil_yield, total, net = cur.fetchone()
    new_net = D(net) + amount
    per_kg_total = new_net / D(oil_yield) if D(oil_yield) > 0 else Decimal('0')
    cur.execute("""UPDATE batch SET total_production_cost = %s, net_oil_cost = %s, oil_cost_per_kg = %s
                   WHERE batch_id = %s""", (q2(D(total) + amount), q2(new_net), q2(per_kg_total), batch_id))
    record(cur, ctx, 'recomputed', amount, quantity, f"Batch {code}: oil cost per kg now {q2(per_kg_total)}",
           material_id=material_id, batch_id=batch_id, affected=('batch', batch_id))
    effects = [{'treatment': 'recomputed', 'batch_code': code, 'amount': q2(amount)}]
    if D(oil_yield) > 0:
        _oil_lot(cur, 'batch', batch_id, amount / D(oil_yield), ctx, effects)
    return effects
