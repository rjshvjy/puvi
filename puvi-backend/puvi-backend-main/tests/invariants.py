"""
Bookkeeping checks that must hold before and after any entry or correction.

Each check returns a list of human-readable violations (empty = OK), so a
test can assert on it and print exactly what broke.
"""
from decimal import Decimal

TOL = Decimal("0.02")  # columns are numeric(10,2); allow rounding of a few paise


def _rows(conn, sql, params=None):
    cur = conn.cursor()
    cur.execute(sql, params or ())
    out = cur.fetchall()
    cur.close()
    return out


def material_stock_ledger(conn):
    """For raw materials: opening + purchases - consumption = closing, and closing >= 0.

    Bulk-oil rows (material_id IS NULL) are not checked: production is added to
    closing_stock without a matching column, so they have no such identity yet.
    """
    bad = []
    for inv_id, mat, op, pu, co, cl in _rows(conn, """
        SELECT inventory_id, material_id, opening_stock, purchases, consumption, closing_stock
        FROM inventory WHERE material_id IS NOT NULL"""):
        op, pu, co, cl = (Decimal(str(x or 0)) for x in (op, pu, co, cl))
        if abs(op + pu - co - cl) > TOL:
            bad.append(f"inventory {inv_id} (material {mat}): {op} + {pu} - {co} != closing {cl}")
        if cl < 0:
            bad.append(f"inventory {inv_id} (material {mat}): negative closing stock {cl}")
    return bad


def no_negative_stock(conn):
    return [f"inventory {i}: closing stock {c}" for i, c in _rows(conn,
            "SELECT inventory_id, closing_stock FROM inventory WHERE closing_stock < 0")]


def purchase_item_arithmetic(conn):
    """amount = qty x rate; total = amount + GST + charges; landed = total / qty."""
    bad = []
    for item_id, q, r, amt, gst, tr, ha, tot, landed in _rows(conn, """
        SELECT item_id, quantity, rate, amount, gst_amount, transport_charges,
               handling_charges, total_amount, landed_cost_per_unit
        FROM purchase_items"""):
        q, r, amt, gst, tr, ha, tot, landed = (Decimal(str(x or 0)) for x in (q, r, amt, gst, tr, ha, tot, landed))
        if abs(q * r - amt) > TOL:
            bad.append(f"purchase item {item_id}: {q} x {r} != amount {amt}")
        if abs(amt + gst + tr + ha - tot) > TOL:
            bad.append(f"purchase item {item_id}: parts do not add to total {tot}")
        if q and abs(tot / q - landed) > TOL:
            bad.append(f"purchase item {item_id}: landed {landed} != {tot}/{q}")
    return bad


def purchase_header_totals(conn):
    """Header subtotal and GST equal the sum of the purchase's items."""
    bad = []
    for pid, sub, gst, isub, igst in _rows(conn, """
        SELECT p.purchase_id, p.subtotal, p.total_gst_amount,
               COALESCE(SUM(i.amount), 0), COALESCE(SUM(i.gst_amount), 0)
        FROM purchases p LEFT JOIN purchase_items i ON i.purchase_id = p.purchase_id
        GROUP BY p.purchase_id"""):
        sub, gst, isub, igst = (Decimal(str(x or 0)) for x in (sub, gst, isub, igst))
        if abs(sub - isub) > TOL:
            bad.append(f"purchase {pid}: subtotal {sub} != items {isub}")
        if abs(gst - igst) > TOL:
            bad.append(f"purchase {pid}: GST {gst} != items {igst}")
    return bad


ALL_CHECKS = [material_stock_ledger, no_negative_stock, purchase_item_arithmetic, purchase_header_totals]


def all_violations(conn):
    out = []
    for check in ALL_CHECKS:
        out += [f"{check.__name__}: {v}" for v in check(conn)]
    return out
