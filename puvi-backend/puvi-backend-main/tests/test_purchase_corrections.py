"""Purchase corrections end to end: edit, reverse, cancel, stock, cost and GST rules."""
from datetime import datetime, timedelta
from decimal import Decimal

import pytest

from invariants import all_violations
from modules.purchase import create_purchase
from utils.corrections import CorrectionError, copy_row, correction_policy, _period
from utils.purchase_corrections import StockShortfall, correct_purchase, today_day

TOL = Decimal("0.05")


def _material(db):
    cur = db.cursor()
    cur.execute("""
        SELECT m.material_id, m.supplier_id, m.gst_rate
        FROM materials m
        JOIN suppliers s ON s.supplier_id = m.supplier_id
        JOIN inventory i ON i.material_id = m.material_id
        WHERE m.short_code IS NOT NULL AND s.short_code IS NOT NULL
        ORDER BY m.material_id LIMIT 1""")
    return cur.fetchone()


def _stock(db, material_id):
    cur = db.cursor()
    cur.execute("SELECT closing_stock, weighted_avg_cost FROM inventory WHERE material_id = %s "
                "ORDER BY inventory_id LIMIT 1", (material_id,))
    return tuple(Decimal(str(x)) for x in cur.fetchone())


def _payload(material_id, supplier_id, gst_rate, qty="100", rate="50", day=None):
    return {"supplier_id": supplier_id, "invoice_ref": "CORR-TEST",
            "purchase_date": day if day is not None else today_day(),
            "items": [{"material_id": material_id, "quantity": qty, "rate": rate,
                       "gst_rate": str(gst_rate)}]}


def _new_purchase(db, qty="100", rate="50"):
    material_id, supplier_id, gst = _material(db)
    cur = db.cursor()
    out = create_purchase(cur, _payload(material_id, supplier_id, gst, qty, rate))
    cur.execute("SELECT created_at, traceable_code FROM purchases WHERE purchase_id = %s",
                (out["purchase_id"],))
    created, code = cur.fetchone()
    return out["purchase_id"], material_id, supplier_id, gst, created, code


def _consume(db, material_id, qty):
    """Stand-in for a batch using seed: take stock out as consumption."""
    db.cursor().execute("""UPDATE inventory SET closing_stock = closing_stock - %s,
                           consumption = consumption + %s WHERE material_id = %s""",
                        (qty, qty, material_id))


def _correct(db, pid, action, category, created, replacement=None, hours=1, **kw):
    return correct_purchase(db.cursor(), pid, action, category, "Test correction", "tester",
                            replacement=replacement, now=created + timedelta(hours=hours),
                            create_purchase=create_purchase, **kw)


def test_cancel_takes_stock_back_out_at_its_own_cost(db):
    material_id, supplier_id, gst = _material(db)
    before = _stock(db, material_id)
    pid, *_rest, created, _code = _new_purchase(db)
    _correct(db, pid, "cancel", "DUPLICATE", created, hours=48)
    after = _stock(db, material_id)
    assert after[0] == before[0]
    assert abs(after[1] - before[1]) <= TOL
    assert all_violations(db) == []


def test_cancel_refuses_other_categories(db):
    pid, *_rest, created, _code = _new_purchase(db)
    with pytest.raises(CorrectionError):
        _correct(db, pid, "cancel", "AMOUNT_TYPO", created, hours=48)


def test_edit_quantity_within_window_keeps_code_and_posts_mirror(db):
    material_id, supplier_id, gst = _material(db)
    before = _stock(db, material_id)
    pid, material_id, supplier_id, gst, created, code = _new_purchase(db, qty="100")
    out = _correct(db, pid, "edit", "QUICK_EDIT", created,
                   replacement=_payload(material_id, supplier_id, gst, qty="80"))
    assert _stock(db, material_id)[0] == before[0] + 80
    cur = db.cursor()
    cur.execute("SELECT record_status, traceable_code, replaces FROM purchases WHERE purchase_id = %s",
                (out["new_id"],))
    status, new_code, replaces = cur.fetchone()
    assert status == "active" and new_code == code and replaces == pid
    cur.execute("SELECT SUM(quantity) FROM purchase_items WHERE purchase_id = %s", (out["reversal_id"],))
    assert cur.fetchone()[0] == -100
    assert all_violations(db) == []


def test_edit_refused_after_window_but_reverse_allowed(db):
    material_id, supplier_id, gst = _material(db)
    pid, material_id, supplier_id, gst, created, _code = _new_purchase(db)
    with pytest.raises(CorrectionError):
        _correct(db, pid, "edit", "QTY_AMEND", created, hours=30,
                 replacement=_payload(material_id, supplier_id, gst, qty="90"))
    out = _correct(db, pid, "reverse", "QTY_AMEND", created, hours=30,
                   replacement=_payload(material_id, supplier_id, gst, qty="90"))
    assert out["new_id"] and out["reversal_id"]
    assert all_violations(db) == []


def test_quantity_cut_below_what_is_left_is_refused_with_dependants(db):
    pid, material_id, supplier_id, gst, created, _code = _new_purchase(db, qty="100")
    _, closing = _stock(db, material_id)[0], None
    _consume(db, material_id, _stock(db, material_id)[0] - 10)  # only 10 left
    with pytest.raises(StockShortfall) as err:
        _correct(db, pid, "cancel", "FICTITIOUS", created, hours=48)
    assert err.value.shortfalls[0]["short_by"] == 90


def test_rate_fix_on_used_stock_goes_to_period_line_without_linked_batch(db):
    pid, material_id, supplier_id, gst, created, _code = _new_purchase(db, qty="100", rate="50")
    left = Decimal("40")
    _consume(db, material_id, _stock(db, material_id)[0] - left)
    avg_before = _stock(db, material_id)[1]
    out = _correct(db, pid, "reverse", "AMOUNT_TYPO", created, hours=30,
                   replacement=_payload(material_id, supplier_id, gst, qty="100", rate="60"))
    landed_diff = Decimal("10") * (1 + Decimal(str(gst)) / 100)
    lines = out["cost_corrections"]
    assert len(lines) == 1 and lines[0]["treatment"] == "period_line"
    assert abs(Decimal(str(lines[0]["amount"])) - landed_diff * 60) <= TOL
    # The 40 still on hand carry the new rate.
    stock, avg = _stock(db, material_id)
    assert stock == left
    assert abs(avg - (avg_before + landed_diff)) <= TOL
    assert all_violations(db) == []


def test_rate_fix_same_month_recomputes_linked_batch_with_unused_oil(db):
    pid, material_id, supplier_id, gst, created, code = _new_purchase(db, qty="100", rate="50")
    cur = db.cursor()
    cur.execute("SELECT batch_id FROM batch WHERE record_status = 'active' ORDER BY batch_id LIMIT 1")
    template = cur.fetchone()[0]
    batch_id = copy_row(cur, "batch", template, {
        "batch_code": "TEST-BATCH-RECOMP", "traceable_code": "TBR-1",
        "seed_purchase_code": code, "seed_material_id": material_id,
        "seed_quantity_before_drying": 100, "production_date": today_day()})
    cur.execute("SELECT net_oil_cost FROM batch WHERE batch_id = %s", (batch_id,))
    net_before = Decimal(str(cur.fetchone()[0]))
    _consume(db, material_id, _stock(db, material_id)[0])  # all of it went into the batch
    out = correct_purchase(cur, pid, "reverse", "AMOUNT_TYPO", "Rate keyed wrong", "tester",
                           replacement=_payload(material_id, supplier_id, gst, qty="100", rate="55"),
                           now=datetime.now() + timedelta(hours=30), create_purchase=create_purchase)
    landed_diff = Decimal("5") * (1 + Decimal(str(gst)) / 100) * 100
    assert [c["treatment"] for c in out["cost_corrections"]] == ["recomputed"]
    cur.execute("SELECT net_oil_cost FROM batch WHERE batch_id = %s", (batch_id,))
    assert abs(Decimal(str(cur.fetchone()[0])) - (net_before + landed_diff)) <= TOL


def test_gst_guard_covers_purchases_but_not_batches(db):
    pid, *_rest, created, _code = _new_purchase(db)
    cur = db.cursor()
    cur.execute("INSERT INTO gst_return_filings (period, filed_on) VALUES (%s, %s)",
                (_period(today_day()), today_day()))
    assert correction_policy(cur, "purchases", pid, now=created)["blocked"]
    cur.execute("SELECT batch_id FROM batch WHERE record_status = 'active' ORDER BY batch_id LIMIT 1")
    batch_id = cur.fetchone()[0]
    cur.execute("SELECT production_date FROM batch WHERE batch_id = %s", (batch_id,))
    cur.execute("INSERT INTO gst_return_filings (period, filed_on) VALUES (%s, %s) ON CONFLICT DO NOTHING",
                (_period(cur.fetchone()[0]), today_day()))
    assert not correction_policy(cur, "batch", batch_id)["blocked"]


def test_entry_endpoint_and_correct_endpoint(client, db):
    pid, material_id, supplier_id, gst, created, _code = _new_purchase(db)
    res = client.get(f"/api/purchases/{pid}/entry")
    body = res.get_json()
    assert res.status_code == 200 and body["success"]
    assert body["data"]["policy"]["edit"] is True
    assert body["data"]["purchase"]["purchase_date"].count("-") == 2
    res = client.post(f"/api/purchases/{pid}/correct", json={
        "action": "cancel", "category": "DUPLICATE", "reason": "Entered twice", "user": "tester"})
    assert res.status_code == 200, res.get_json()
    res = client.get(f"/api/purchases/{pid}/entry")
    data = res.get_json()["data"]
    assert data["purchase"]["record_status"] == "cancelled"
    assert data["history"][0]["action"] == "CANCEL"
