"""Stock and cost bookkeeping holds on the seed data and after new entries."""
from decimal import Decimal

from invariants import all_violations


def test_seed_data_is_consistent(db):
    assert all_violations(db) == []


def _inventory(db, material_id):
    cur = db.cursor()
    cur.execute("SELECT closing_stock, weighted_avg_cost, purchases FROM inventory WHERE material_id = %s",
                (material_id,))
    row = cur.fetchone()
    return tuple(Decimal(str(x)) for x in row) if row else None


def _purchasable_material(db):
    """A material and supplier from the seed that already has stock and short codes."""
    cur = db.cursor()
    cur.execute("""
        SELECT m.material_id, m.supplier_id, m.gst_rate
        FROM materials m
        JOIN suppliers s ON s.supplier_id = m.supplier_id
        JOIN inventory i ON i.material_id = m.material_id
        WHERE m.short_code IS NOT NULL AND s.short_code IS NOT NULL
        ORDER BY m.material_id LIMIT 1""")
    return cur.fetchone()


def test_purchase_adds_stock_at_weighted_average(client, db):
    material_id, supplier_id, gst_rate = _purchasable_material(db)
    before_stock, before_avg, before_purchases = _inventory(db, material_id)

    qty, rate = Decimal("100"), Decimal("50")
    res = client.post("/api/add_purchase", json={
        "supplier_id": supplier_id,
        "invoice_ref": "TEST-INV-001",
        "purchase_date": "05-12-2026",
        "items": [{"material_id": material_id, "quantity": str(qty), "rate": str(rate),
                   "gst_rate": str(gst_rate)}],
    })
    body = res.get_json()
    assert res.status_code in (200, 201) and body["success"], body

    after_stock, after_avg, after_purchases = _inventory(db, material_id)
    assert after_stock == before_stock + qty
    assert after_purchases == before_purchases + qty

    landed = rate * (1 + Decimal(str(gst_rate)) / 100)
    expected_avg = (before_stock * before_avg + qty * landed) / (before_stock + qty)
    assert abs(after_avg - expected_avg) <= Decimal("0.02")

    assert all_violations(db) == []
