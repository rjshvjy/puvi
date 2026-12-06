"""The single stock record (stock_movements view) and cost flow into blends and bottles."""
import json
from datetime import datetime, timedelta
from decimal import Decimal

from invariants import all_violations
from modules.purchase import create_purchase
from utils.corrections import copy_row
from utils.purchase_corrections import correct_purchase, today_day

TOL = Decimal("0.10")


def _material(db):
    cur = db.cursor()
    cur.execute("""
        SELECT m.material_id, m.supplier_id, m.gst_rate
        FROM materials m JOIN suppliers s ON s.supplier_id = m.supplier_id
        JOIN inventory i ON i.material_id = m.material_id
        WHERE m.short_code IS NOT NULL AND s.short_code IS NOT NULL
        ORDER BY m.material_id LIMIT 1""")
    return cur.fetchone()


def _payload(material_id, supplier_id, gst, qty="100", rate="50"):
    return {"supplier_id": supplier_id, "invoice_ref": "FLOW-TEST", "purchase_date": today_day(),
            "items": [{"material_id": material_id, "quantity": qty, "rate": rate, "gst_rate": str(gst)}]}


def _lot(db, kind, table, lot_id):
    cur = db.cursor()
    cur.execute("SELECT quantity_in, quantity_out, quantity_left FROM stock_lot_balances "
                "WHERE item_kind = %s AND lot_table = %s AND lot_id = %s", (kind, table, lot_id))
    row = cur.fetchone()
    return tuple(Decimal(str(x)) for x in row) if row else None


def _chain(db):
    """
    A purchase of 100 kg seed, a batch that crushed all of it into 40 kg oil,
    a blend that took 10 kg of that oil, and a packing run that bottled 20 kg
    of it into 20 bottles. Returns the ids.
    """
    material_id, supplier_id, gst = _material(db)
    cur = db.cursor()
    out = create_purchase(cur, _payload(material_id, supplier_id, gst))
    pid = out["purchase_id"]
    code = out["traceable_codes"][0]
    cur.execute("SELECT item_id FROM purchase_items WHERE purchase_id = %s", (pid,))
    item_id = cur.fetchone()[0]

    cur.execute("SELECT batch_id FROM batch WHERE record_status = 'active' ORDER BY batch_id LIMIT 1")
    batch_id = copy_row(cur, "batch", cur.fetchone()[0], {
        "batch_code": "FLOW-B1", "traceable_code": "FLOWB1", "seed_purchase_code": code,
        "seed_material_id": material_id, "seed_quantity_before_drying": 100,
        "production_date": today_day(), "oil_yield": 40, "net_oil_cost": 4000,
        "total_production_cost": 5000, "oil_cost_per_kg": 100, "oil_cake_yield": 0})
    cur.execute("UPDATE inventory SET closing_stock = closing_stock - 100, consumption = consumption + 100 "
                "WHERE material_id = %s", (material_id,))

    cur.execute("SELECT blend_id FROM blend_batches WHERE record_status = 'active' ORDER BY blend_id LIMIT 1")
    blend_id = copy_row(cur, "blend_batches", cur.fetchone()[0], {
        "blend_code": "FLOW-BL1", "traceable_code": "FLOWBL1", "blend_date": today_day(),
        "total_quantity": 10, "weighted_avg_cost": 100})
    cur.execute("""INSERT INTO blend_batch_components (blend_id, oil_type, source_type, source_batch_id,
                   source_batch_code, quantity_used, percentage, cost_per_unit)
                   VALUES (%s, 'Groundnut', 'extraction', %s, 'FLOW-B1', 10, 100, 100)""", (blend_id, batch_id))

    cur.execute("SELECT production_id FROM sku_production WHERE record_status = 'active' "
                "ORDER BY production_id LIMIT 1")
    prod_id = copy_row(cur, "sku_production", cur.fetchone()[0], {
        "production_code": "FLOW-P1", "traceable_code": "FLOWP1", "production_date": today_day(),
        "total_oil_quantity": 20, "weighted_oil_cost": 100, "oil_cost_total": 2000,
        "material_cost_total": 200, "labor_cost_total": 0, "total_production_cost": 2200,
        "bottles_produced": 20, "cost_per_bottle": 110})
    cur.execute("""INSERT INTO sku_oil_allocation (production_id, source_type, source_id, source_traceable_code,
                   quantity_allocated, oil_cost_per_kg, allocation_cost)
                   VALUES (%s, 'batch', %s, 'FLOWB1', 20, 100, 2000)""", (prod_id, batch_id))
    return dict(pid=pid, item_id=item_id, batch_id=batch_id, blend_id=blend_id, prod_id=prod_id,
                material_id=material_id, supplier_id=supplier_id, gst=gst)


def _sell(db, prod_id, bottles):
    cur = db.cursor()
    cur.execute("SELECT outbound_id FROM sku_outbound WHERE transaction_type = 'sales' "
                "AND record_status = 'active' ORDER BY outbound_id LIMIT 1")
    out_id = copy_row(cur, "sku_outbound", cur.fetchone()[0], {"outbound_code": "FLOW-OUT1",
                                                              "outbound_date": today_day()})
    cur.execute("SELECT sku_id FROM sku_production WHERE production_id = %s", (prod_id,))
    sku_id = cur.fetchone()[0]
    alloc = {"allocations": [{"production_id": prod_id, "quantity": bottles, "production_cost": 110}]}
    cur.execute("""INSERT INTO sku_outbound_items (outbound_id, sku_id, quantity_ordered, allocation_data)
                   VALUES (%s, %s, %s, %s)""", (out_id, sku_id, bottles, json.dumps(alloc)))


def test_ledger_follows_the_chain(db):
    c = _chain(db)
    assert _lot(db, "material", "purchase_items", c["item_id"]) == (100, 100, 0)
    assert _lot(db, "oil", "batch", c["batch_id"]) == (40, 30, 10)      # 10 blended + 20 packed
    assert _lot(db, "oil", "blend", c["blend_id"]) == (10, 0, 10)
    assert _lot(db, "sku", "sku_production", c["prod_id"]) == (20, 0, 20)
    _sell(db, c["prod_id"], 5)
    assert _lot(db, "sku", "sku_production", c["prod_id"])[2] == 15


def test_cancelled_entry_leaves_the_ledger(db):
    material_id, supplier_id, gst = _material(db)
    cur = db.cursor()
    out = create_purchase(cur, _payload(material_id, supplier_id, gst))
    cur.execute("SELECT i.item_id, p.created_at FROM purchase_items i JOIN purchases p USING (purchase_id) "
                "WHERE p.purchase_id = %s", (out["purchase_id"],))
    item_id, created = cur.fetchone()
    correct_purchase(cur, out["purchase_id"], "cancel", "DUPLICATE", "twice", "tester",
                     now=created + timedelta(days=2), create_purchase=create_purchase)
    assert _lot(db, "material", "purchase_items", item_id) is None


def _rate_fix(db, c, new_rate):
    return correct_purchase(db.cursor(), c["pid"], "reverse", "AMOUNT_TYPO", "Rate keyed wrong", "tester",
                            replacement=_payload(c["material_id"], c["supplier_id"], c["gst"], "100", new_rate),
                            now=datetime.now() + timedelta(hours=30), create_purchase=create_purchase)


def _cost(db, sql, key):
    cur = db.cursor()
    cur.execute(sql, (key,))
    return Decimal(str(cur.fetchone()[0]))


def test_rate_fix_flows_into_blend_and_bottle_cost(db):
    c = _chain(db)
    out = _rate_fix(db, c, "54")                      # +4 per kg of seed, before GST
    seed_diff = Decimal("4") * (1 + Decimal(str(c["gst"])) / 100) * 100   # on 100 kg
    per_kg_oil = seed_diff / 40                        # batch made 40 kg of oil
    kinds = [e.get("batch_code") or e.get("blend_code") or e.get("packing_code") for e in out["cost_corrections"]]
    assert kinds == ["FLOW-B1", "FLOW-BL1", "FLOW-P1"]
    assert abs(_cost(db, "SELECT oil_cost_per_kg FROM batch WHERE batch_id = %s", c["batch_id"])
               - (100 + per_kg_oil)) <= TOL
    assert abs(_cost(db, "SELECT weighted_avg_cost FROM blend_batches WHERE blend_id = %s", c["blend_id"])
               - (100 + per_kg_oil)) <= TOL
    # 20 kg of the oil went into 20 bottles: each bottle carries 1 kg's share
    assert abs(_cost(db, "SELECT cost_per_bottle FROM sku_production WHERE production_id = %s", c["prod_id"])
               - (110 + per_kg_oil)) <= TOL
    assert all_violations(db) == []


def test_packing_run_with_sales_keeps_its_cost(db):
    c = _chain(db)
    _sell(db, c["prod_id"], 5)
    out = _rate_fix(db, c, "54")
    sold = [e for e in out["cost_corrections"] if e.get("packing_code") == "FLOW-P1"]
    assert sold and sold[0]["treatment"] == "period_line"
    assert _cost(db, "SELECT cost_per_bottle FROM sku_production WHERE production_id = %s", c["prod_id"]) == 110
    # The blend, which has sold nothing, is still re-costed
    assert any(e.get("blend_code") == "FLOW-BL1" and e["treatment"] == "recomputed"
               for e in out["cost_corrections"])


def test_stock_endpoints(client, db):
    c = _chain(db)
    res = client.get("/api/stock/lots?kind=oil&with_uses=1")
    body = res.get_json()
    assert res.status_code == 200 and body["success"], body
    lot = next(l for l in body["data"] if l["lot_table"] == "batch" and l["lot_id"] == c["batch_id"])
    assert lot["lot_code"] == "FLOW-B1" and lot["quantity_left"] == 10
    assert lot["item_name"] == "Groundnut"  # an oil lot is named by its oil, not the bottles it went into
    assert {u["type"] for u in lot["uses"]} == {"blend_component", "packing_oil"}
    res = client.get("/api/stock/reconcile")
    body = res.get_json()
    assert res.status_code == 200 and body["success"], body
    assert {"materials", "oils", "overdrawn_lots", "mismatches"} <= set(body["data"])
