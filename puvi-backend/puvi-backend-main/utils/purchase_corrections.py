"""
Purchase corrections: Edit (within the edit window), Reverse and Cancel, with
their stock and cost effects. One purchase is corrected as a whole document:
its header and every item.

Rules (see the rectification doc, "Reversals across the production chain"):
  * A correction may take stock out only down to what is still on hand. If the
    goods have been used, it is refused and the batches that may have used
    them are listed.
  * Stock leaves at the item's own landed cost (moving average rolled back).
  * A rate change on stock already used (owner's decision, 05-12-2026):
      - same month as the purchase: the batches made from it are re-costed,
        and the change is carried into their blends and packing runs
        (utils.cost_flow); a packing run that has sold bottles keeps its cost
        and its share goes to the month's cost-corrections line;
      - otherwise the difference goes to a cost-corrections line in the
        month of the correction.
    The share still in stock is revalued in inventory either way.
  * GST: purchases carry GST, so a month whose return is filed needs an admin
    (utils.corrections.correction_policy).
"""
from datetime import datetime
from decimal import Decimal

from utils.corrections import (CANCEL_CATEGORIES, CorrectionError, _period, _require,
                               _snapshot, cancel_row, correction_policy, log_correction,
                               reverse_row, validate_reason, EPOCH)
from utils.cost_flow import propagate_batch_cost, record

HEADER_NEGATE = ['subtotal', 'total_gst_amount', 'total_cost', 'transport_cost', 'loading_charges']
ITEM_NEGATE = ['quantity', 'amount', 'gst_amount', 'transport_charges', 'handling_charges', 'total_amount']
ACTIONS = {'edit': 'EDIT', 'reverse': 'REVERSE', 'cancel': 'CANCEL'}
CENT = Decimal('0.01')


class StockShortfall(CorrectionError):
    """The correction would take out more stock than is on hand."""

    def __init__(self, message, shortfalls, dependants):
        super().__init__(message)
        self.shortfalls = shortfalls
        self.dependants = dependants


def D(value):
    return Decimal(str(value or 0))


def today_day(now=None):
    return ((now or datetime.now()).date() - EPOCH).days


# ---------------------------------------------------------------- reading

def purchase_header(cur, purchase_id):
    cur.execute("""
        SELECT p.*, s.supplier_name
        FROM purchases p LEFT JOIN suppliers s ON s.supplier_id = p.supplier_id
        WHERE p.purchase_id = %s""", (purchase_id,))
    row = cur.fetchone()
    if row is None:
        raise CorrectionError(f"Purchase {purchase_id} not found")
    return dict(zip([d[0] for d in cur.description], row))


def purchase_items(cur, purchase_id):
    cur.execute("""
        SELECT i.*, m.material_name, m.unit
        FROM purchase_items i JOIN materials m ON m.material_id = i.material_id
        WHERE i.purchase_id = %s ORDER BY i.item_id""", (purchase_id,))
    cols = [d[0] for d in cur.description]
    return [dict(zip(cols, r)) for r in cur.fetchall()]


def _stock(cur, material_id, lock=False):
    cur.execute(f"""
        SELECT inventory_id, closing_stock, weighted_avg_cost
        FROM inventory WHERE material_id = %s
        ORDER BY inventory_id LIMIT 1 {'FOR UPDATE' if lock else ''}""", (material_id,))
    row = cur.fetchone()
    return (row[0], D(row[1]), D(row[2])) if row else (None, Decimal('0'), Decimal('0'))


def batch_oil_used(cur, batch_id):
    """True when any of the batch's oil has gone into a blend or a packing run."""
    cur.execute("""
        SELECT EXISTS (SELECT 1 FROM blend_batch_components c
                       JOIN blend_batches b ON b.blend_id = c.blend_id
                       WHERE c.source_type = 'extraction' AND c.source_batch_id = %s
                         AND b.record_status = 'active')
            OR EXISTS (SELECT 1 FROM sku_oil_allocation a
                       JOIN sku_production p ON p.production_id = a.production_id
                       WHERE a.source_type = 'batch' AND a.source_id = %s
                         AND p.record_status = 'active')""", (batch_id, batch_id))
    return cur.fetchone()[0]


def dependants(cur, header, items):
    """
    Batches that used, or may have used, this purchase's materials: those that
    name its traceable code, plus any batch of the same seed made on or after
    the purchase date. Newest first.
    """
    material_ids = [i['material_id'] for i in items]
    cur.execute("""
        SELECT batch_id, batch_code, production_date, seed_quantity_before_drying,
               seed_purchase_code = %s AS direct
        FROM batch
        WHERE record_status = 'active' AND is_reversal IS NOT TRUE
          AND (seed_purchase_code = %s
               OR (seed_material_id = ANY(%s) AND production_date >= %s))
        ORDER BY production_date DESC, batch_id DESC""",
                (header['traceable_code'], header['traceable_code'], material_ids,
                 header['purchase_date'] or 0))
    out = []
    for batch_id, code, day, seed_qty, direct in cur.fetchall():
        out.append({'batch_id': batch_id, 'batch_code': code, 'production_date': day,
                    'seed_quantity': float(seed_qty or 0), 'direct': bool(direct),
                    'oil_used': batch_oil_used(cur, batch_id)})
    return out


def lot_used(cur, item_id):
    """How much of one purchase line the stock record shows as used (by batches naming it)."""
    cur.execute("""SELECT COALESCE(quantity_out, 0) FROM stock_lot_balances
                   WHERE item_kind = 'material' AND lot_table = 'purchase_items' AND lot_id = %s""",
                (item_id,))
    row = cur.fetchone()
    return D(row[0]) if row else Decimal('0')


def shortfalls(cur, old_items, new_items):
    """
    Materials whose stock would go below zero after the correction, or whose
    purchase line is named by batches for more than the corrected quantity.
    """
    out = []
    new_qty = {}
    for i in new_items:
        new_qty[i['material_id']] = new_qty.get(i['material_id'], Decimal('0')) + D(i['quantity'])
    for i in old_items:
        used = lot_used(cur, i['item_id'])
        if used > new_qty.get(i['material_id'], Decimal('0')):
            out.append({'material_id': i['material_id'], 'material_name': i.get('material_name'),
                        'on_hand': float(D(i['quantity']) - used), 'to_remove': float(D(i['quantity'])),
                        'short_by': float(used - new_qty.get(i['material_id'], Decimal('0')))})
    if out:
        return out
    net = {}
    for i in old_items:
        net[i['material_id']] = net.get(i['material_id'], Decimal('0')) - D(i['quantity'])
    for i in new_items:
        net[i['material_id']] = net.get(i['material_id'], Decimal('0')) + D(i['quantity'])
    out = []
    for material_id, change in net.items():
        if change >= 0:
            continue
        _, closing, _ = _stock(cur, material_id)
        if closing + change < 0:
            name = next((i.get('material_name') for i in old_items if i['material_id'] == material_id), None)
            out.append({'material_id': material_id, 'material_name': name,
                        'on_hand': float(closing), 'to_remove': float(-change),
                        'short_by': float(-(closing + change))})
    return out


# ---------------------------------------------------------------- stock

def _set_material_cost(cur, material_id):
    cur.execute("""
        UPDATE materials SET current_cost = (
            SELECT weighted_avg_cost FROM inventory WHERE material_id = %s
            ORDER BY inventory_id DESC LIMIT 1)
        WHERE material_id = %s""", (material_id, material_id))


def remove_from_stock(cur, material_id, qty, landed, day):
    """Take a purchased quantity back out at its own landed cost."""
    inv_id, closing, avg = _stock(cur, material_id, lock=True)
    qty, landed = D(qty), D(landed)
    if inv_id is None or closing < qty:
        raise CorrectionError(f"Not enough stock of material {material_id} to take out {qty}")
    new_closing = closing - qty
    value = closing * avg - qty * landed
    new_avg = (value / new_closing) if new_closing > 0 else avg
    if new_avg < 0:
        new_avg = Decimal('0')
    cur.execute("""
        UPDATE inventory SET closing_stock = %s, purchases = purchases - %s,
               weighted_avg_cost = %s, last_updated = %s
        WHERE inventory_id = %s""",
                (float(new_closing), float(qty), float(new_avg.quantize(CENT)), day, inv_id))
    _set_material_cost(cur, material_id)


def adjust_stock_value(cur, material_id, amount):
    """Change the value of stock on hand by `amount` (quantity unchanged)."""
    inv_id, closing, avg = _stock(cur, material_id, lock=True)
    if inv_id is None or closing <= 0 or amount == 0:
        return False
    new_avg = max(Decimal('0'), (closing * avg + D(amount)) / closing)
    cur.execute("UPDATE inventory SET weighted_avg_cost = %s WHERE inventory_id = %s",
                (float(new_avg.quantize(CENT)), inv_id))
    _set_material_cost(cur, material_id)
    return True


# ---------------------------------------------------------------- rate rule

def apply_rate_rule(cur, header, old_items, new_items, closing_before, replacement_id, user, now=None,
                    used_before=None):
    """
    For each material whose landed cost changed, move the difference on the
    quantity already used out of stock value and into either the batches
    (recompute) or a cost-corrections line. Returns what was done.
    """
    day = today_day(now)
    used_before = used_before or {}
    same_month = header['purchase_date'] is not None and \
        _period(header['purchase_date']) == _period(day)
    old_by_mat = {i['material_id']: i for i in old_items}
    done = []
    for new in new_items:
        old = old_by_mat.get(new['material_id'])
        if old is None:
            continue
        diff_per_unit = D(new['landed_cost_per_unit']) - D(old['landed_cost_per_unit'])
        # Used = what the stock record shows batches took from this line, or,
        # when pooled stock is lower than the line, what must have gone.
        pooled = max(Decimal('0'), D(old['quantity']) - closing_before.get(new['material_id'], Decimal('0')))
        used = max(pooled, used_before.get(old['item_id'], Decimal('0')))
        used = min(used, D(new['quantity']))
        if diff_per_unit == 0 or used <= 0:
            continue
        diff = diff_per_unit * used
        # The stock removal and re-entry put the whole difference on stock on hand;
        # the used share does not belong there.
        adjust_stock_value(cur, new['material_id'], -diff)

        ctx = {'day': day, 'source_table': 'purchases', 'source_id': header['purchase_id'],
               'replacement_id': replacement_id, 'user': user}
        left_qty, left = used, diff
        if same_month:
            # Batches made from this purchase take their share, and carry it on
            # into the blends and packing runs made from their oil.
            for b in dependants(cur, header, [old]):
                if left_qty <= 0:
                    break
                if not b['direct']:
                    continue
                qty = min(left_qty, D(b['seed_quantity']))
                share = (diff * qty / used)
                done += propagate_batch_cost(cur, b['batch_id'], share, ctx,
                                             material_id=new['material_id'], quantity=qty)
                left_qty -= qty
                left -= share
        if left_qty > 0 and left != 0:
            record(cur, ctx, 'period_line', left, left_qty, 'Rate corrected after the stock was used',
                   material_id=new['material_id'], affected=('materials', new['material_id']))
            done.append({'treatment': 'period_line', 'period': _period(day),
                         'amount': float(left.quantize(CENT))})
    return done


# ---------------------------------------------------------------- the correction

def correct_purchase(cur, purchase_id, action, category, reason, user,
                     replacement=None, is_admin=False, now=None, create_purchase=None, role=None):
    """
    Edit, reverse or cancel one purchase. `replacement` is a full purchase in
    add_purchase's shape (required for edit, optional for reverse, refused for
    cancel). `create_purchase` is modules.purchase.create_purchase, passed in
    to avoid a circular import.

    Returns {'action', 'reversal_id', 'new_id', 'cost_corrections'}.
    Raises CorrectionError (or StockShortfall) when the rules refuse it.
    """
    if action not in ACTIONS:
        raise CorrectionError(f"Unknown action {action}; use edit, reverse or cancel")
    if action == 'cancel' and category not in CANCEL_CATEGORIES:
        raise CorrectionError("Cancel is only for a duplicate entry or one that did not happen; "
                              "use Edit or Reverse for anything else")
    if action == 'edit' and not replacement:
        raise CorrectionError("An edit needs the corrected purchase")
    if action == 'cancel' and replacement:
        raise CorrectionError("Cancel takes no replacement; use Reverse to post a corrected entry")
    validate_reason(cur, category, reason)
    _require(correction_policy(cur, 'purchases', purchase_id, is_admin, now, role, user), action)

    header = purchase_header(cur, purchase_id)
    old_items = [i for i in purchase_items(cur, purchase_id) if i['record_status'] == 'active']
    planned = [{'material_id': int(i['material_id']), 'quantity': i['quantity']}
               for i in (replacement or {}).get('items', [])]

    short = shortfalls(cur, old_items, planned)
    if short:
        names = ", ".join(f"{s['material_name'] or s['material_id']} (short by {s['short_by']:g})"
                          for s in short)
        raise StockShortfall(
            f"Some of this stock has already been used: {names}. Reverse the batches that "
            "used it first, or record the difference as a stock adjustment.",
            short, dependants(cur, header, old_items))

    closing_before = {i['material_id']: _stock(cur, i['material_id'])[1] for i in old_items}
    used_before = {i['item_id']: lot_used(cur, i['item_id']) for i in old_items}
    before = _snapshot(cur, 'purchases', purchase_id)
    day = today_day(now)

    reversal_id = new_id = None
    if action == 'cancel':
        cancel_row(cur, 'purchases', purchase_id)
        for i in old_items:
            cancel_row(cur, 'purchase_items', i['item_id'])
    else:
        reversal_id = reverse_row(cur, 'purchases', purchase_id, HEADER_NEGATE, {'created_by': user})
        for i in old_items:
            reverse_row(cur, 'purchase_items', i['item_id'], ITEM_NEGATE, {'purchase_id': reversal_id})

    new_items = []
    if replacement:
        first = replacement['items'][0]
        keep = (header['traceable_code']
                if old_items and int(first['material_id']) == old_items[0]['material_id']
                and int(replacement['supplier_id']) == header['supplier_id'] else None)
        replacement = {**replacement, 'created_by': user}
        try:
            created = create_purchase(cur, replacement, keep_code=keep)
        except ValueError as e:
            raise CorrectionError(str(e))
        new_id = created['purchase_id']
        cur.execute("UPDATE purchases SET replaces = %s WHERE purchase_id = %s", (purchase_id, new_id))
        new_items = purchase_items(cur, new_id)

    for i in old_items:
        remove_from_stock(cur, i['material_id'], i['quantity'], i['landed_cost_per_unit'], day)

    cost = apply_rate_rule(cur, header, old_items, new_items, closing_before, new_id, user, now,
                           used_before) \
        if new_items else []

    log_correction(cur, 'purchases', purchase_id, ACTIONS[action], category, reason, user,
                   before, purchase_header(cur, new_id) if new_id else None,
                   related_record_id=new_id or reversal_id, module='purchase')
    return {'action': action, 'reversal_id': reversal_id, 'new_id': new_id, 'cost_corrections': cost}


def entry_view(cur, purchase_id, is_admin=False, now=None, role=None, user=None):
    """Everything the entry page needs: the purchase, what may be done, its history."""
    header = purchase_header(cur, purchase_id)
    items = purchase_items(cur, purchase_id)
    live_items = [i for i in items if i['record_status'] == 'active']
    policy = correction_policy(cur, 'purchases', purchase_id, is_admin, now, role, user)
    deps = dependants(cur, header, live_items) if header['record_status'] == 'active' else []
    stock = {}
    for i in live_items:
        _, closing, avg = _stock(cur, i['material_id'])
        stock[i['material_id']] = {'on_hand': float(closing), 'avg_cost': float(avg)}

    cur.execute("""
        SELECT audit_id, action, category, reason, changed_by, changed_at, related_record_id
        FROM transaction_audit_log
        WHERE table_name = 'purchases' AND record_id = %s ORDER BY audit_id""", (purchase_id,))
    cols = [d[0] for d in cur.description]
    history = [dict(zip(cols, r)) for r in cur.fetchall()]
    cur.execute("SELECT code, label, description FROM correction_categories "
                "WHERE is_active ORDER BY sort_order")
    categories = [dict(zip(('code', 'label', 'description'), r)) for r in cur.fetchall()]
    cur.execute("SELECT * FROM cost_corrections WHERE source_table = 'purchases' AND source_id = %s "
                "ORDER BY correction_id", (purchase_id,))
    cols = [d[0] for d in cur.description]
    costs = [dict(zip(cols, r)) for r in cur.fetchall()]
    return {'purchase': header, 'items': items, 'policy': policy, 'dependants': deps,
            'stock': stock, 'history': history, 'categories': categories,
            'cost_corrections': costs}
