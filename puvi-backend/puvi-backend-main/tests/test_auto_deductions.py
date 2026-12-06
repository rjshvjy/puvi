"""Packing, blending and batches take stock automatically and refuse when it is not there."""
from decimal import Decimal

TODAY = "2026-12-06"


def _q(db, sql, args=()):
    cur = db.cursor()
    cur.execute(sql, args)
    return cur.fetchall()


def _one(db, sql, args=()):
    row = _q(db, sql, args)[0][0]
    return Decimal(str(row)) if row is not None else None


def _lot_left(db, table, lot_id):
    return _one(db, "SELECT quantity_left FROM stock_lot_balances "
                    "WHERE item_kind = 'oil' AND lot_table = %s AND lot_id = %s", (table, lot_id))


def _material_left(db, material_id):
    return _one(db, "SELECT COALESCE(SUM(quantity), 0) FROM stock_movements "
                    "WHERE item_kind = 'material' AND material_id = %s", (material_id,))


def _inv(db, material_id):
    return _one(db, "SELECT closing_stock FROM inventory WHERE material_id = %s", (material_id,))


def _pool(db, oil_type):
    return _one(db, "SELECT closing_stock FROM inventory WHERE is_bulk_oil AND source_type = 'extraction' "
                    "AND material_id IS NULL AND oil_type = %s ORDER BY inventory_id DESC LIMIT 1", (oil_type,))


def _batch_total(db, oil_type):
    return _one(db, "SELECT SUM(quantity_left) FROM stock_lot_balances "
                    "WHERE item_kind = 'oil' AND lot_table = 'batch' AND oil_type = %s", (oil_type,))


def _stock_packing_materials(db, qty=300):
    # Test data packed bottles (25) and labels (34) it never bought: buy some
    from modules.purchase import create_purchase
    cur = db.cursor()
    for material_id in (25, 34):
        cur.execute("SELECT supplier_id, gst_rate FROM materials WHERE material_id = %s", (material_id,))
        supplier_id, gst = cur.fetchone()
        create_purchase(cur, {"supplier_id": supplier_id, "invoice_ref": f"PACK-{material_id}",
                              "purchase_date": TODAY,
                              "items": [{"material_id": material_id, "quantity": str(qty + 217),
                                         "rate": "5", "gst_rate": str(gst)}]})


def _q_exec(db, sql, args=()):
    db.cursor().execute(sql, args)


def _packing(bottles, allocations):
    return {"sku_id": 1, "bottles_produced": bottles, "production_date": TODAY,
            "packing_date": TODAY, "oil_allocations": allocations}


def _alloc(source_type, source_id, qty, cost=100):
    return {"source_type": source_type, "source_id": source_id, "traceable_code": "GN-TEST",
            "quantity_allocated": qty, "oil_cost_per_kg": cost, "allocation_cost": qty * cost}


def test_packing_takes_oil_bottles_and_labels(client, db):
    _stock_packing_materials(db)
    bottles_before, labels_before = _material_left(db, 25), _material_left(db, 34)
    lot_before = _lot_left(db, "batch", 3)
    shelf = "SELECT quantity_available FROM sku_inventory WHERE sku_id = 1 AND location_id = 14"
    shelf_before = _one(db, shelf)

    r = client.post("/api/sku/production", json=_packing(10, [_alloc("batch", 3, 9.1)]))
    assert r.status_code == 201, r.get_json()

    assert _material_left(db, 25) == bottles_before - 10
    assert _material_left(db, 34) == labels_before - 10
    assert _inv(db, 25) == _material_left(db, 25)       # inventory follows the stock record
    assert _inv(db, 34) == _material_left(db, 34)
    assert _lot_left(db, "batch", 3) == lot_before - Decimal("9.1")
    assert _pool(db, "Groundnut") == _batch_total(db, "Groundnut")
    assert _one(db, shelf) == shelf_before + 10          # second run at the factory adds to its row


def test_packing_refuses_when_bottles_or_labels_are_short(client, db):
    # Bottles and labels stand below zero in the test data: nothing to pack with
    r = client.post("/api/sku/production", json=_packing(10, [_alloc("batch", 3, 9.1)]))
    assert r.status_code == 409
    items = {s["material_id"] for s in r.get_json()["shortfalls"] if s["kind"] == "material"}
    assert items == {25, 34}
    assert _q(db, "SELECT count(*) FROM sku_production WHERE production_date = %s",
              (int(_one(db, "SELECT (DATE %s - DATE '1970-01-01')", (TODAY,))),))[0][0] == 0


def test_packing_refuses_oil_beyond_what_the_lot_holds(client, db):
    _stock_packing_materials(db)
    r = client.post("/api/sku/production", json=_packing(10, [_alloc("batch", 3, 30), _alloc("batch", 3, 30)]))
    assert r.status_code == 409
    short = r.get_json()["shortfalls"]
    assert short[0]["kind"] == "oil" and short[0]["lot_id"] == 3 and short[0]["needed"] == 60
    # An overdrawn lot cannot be packed from at all
    r = client.post("/api/sku/production", json=_packing(1, [_alloc("batch", 1, 0.91)]))
    assert r.status_code == 409


def test_oil_sources_and_fifo_read_the_stock_record(client, db):
    r = client.get("/api/batches_for_oil_type?oil_type=Groundnut Oil")
    got = {(b["source_type"], b["batch_id"]): b["available_quantity"] for b in r.get_json()["batches"]
           if b["source_type"] != "outsourced"}
    assert ("extraction", 1) not in got and ("extraction", 2) not in got   # overdrawn lots are hidden
    assert got[("extraction", 4)] == 27.0 and got[("extraction", 3)] == 48.0

    r = client.post("/api/sku/production/allocate-oil", json={"sku_id": 1, "quantity_required": 60})
    body = r.get_json()
    assert body["success"], body
    assert sum(a["quantity_allocated"] for a in body["allocations"]) == 60
    assert all(a["source_id"] not in (1, 2) for a in body["allocations"] if a["source_type"] == "batch")


def _blend(qty, a=("extraction", 3), b=("extraction", 4)):
    return {"blend_description": "T", "blend_date": TODAY, "total_quantity": qty,
            "components": [
                {"oil_type": "Groundnut Oil", "source_type": a[0], "batch_id": a[1], "percentage": 50,
                 "cost_per_kg": 100, "batch_code": "A"},
                {"oil_type": "Groundnut Oil", "source_type": b[0], "batch_id": b[1], "percentage": 50,
                 "cost_per_kg": 110, "batch_code": "B"}]}


def test_blend_takes_from_each_batch_lot_and_sets_bulk_rows(client, db):
    left3, left4 = _lot_left(db, "batch", 3), _lot_left(db, "batch", 4)
    r = client.post("/api/create_blend", json=_blend(40))
    assert r.status_code == 201, r.get_json()
    blend_id = r.get_json()["blend_id"]

    assert _lot_left(db, "batch", 3) == left3 - 20
    assert _lot_left(db, "batch", 4) == left4 - 20      # batch 4 has no bulk row of its own: no silent skip
    assert _lot_left(db, "blend", blend_id) == 40
    assert _pool(db, "Groundnut") == _batch_total(db, "Groundnut")
    assert _one(db, "SELECT closing_stock FROM inventory WHERE source_type = 'blended' "
                    "AND source_reference_id = %s", (blend_id,)) == 40


def test_blend_refuses_when_a_lot_is_short(client, db):
    count = _q(db, "SELECT count(*) FROM blend_batches")[0][0]
    r = client.post("/api/create_blend", json=_blend(80))   # 40 kg from batch 4, which holds 27
    assert r.status_code == 409
    short = r.get_json()["shortfalls"]
    assert [s["lot_id"] for s in short] == [4]
    assert _q(db, "SELECT count(*) FROM blend_batches")[0][0] == count


def _batch(seed_kg, material_id=24):
    return {"batch_description": "AUTO", "production_date": TODAY, "material_id": material_id,
            "seed_quantity_before_drying": seed_kg, "seed_quantity_after_drying": seed_kg,
            "oil_yield": seed_kg * 0.3, "cake_yield": seed_kg * 0.6, "cake_estimated_rate": 30,
            "sludge_yield": 0, "cost_details": []}


def test_batch_refuses_seed_it_does_not_have(client, db):
    left = _material_left(db, 24)
    r = client.post("/api/add_batch", json=_batch(float(left) + 1))
    assert r.status_code == 409, r.get_json()
    assert r.get_json()["shortfalls"][0]["material_id"] == 24


def test_batch_takes_seed_and_adds_oil(client, db):
    left = _material_left(db, 24)
    r = client.post("/api/add_batch", json=_batch(100))
    assert r.status_code in (200, 201), r.get_json()
    assert _material_left(db, 24) == left - 100
    assert _inv(db, 24) == left - 100
    assert _pool(db, "Mustard") == _batch_total(db, "Mustard")


def test_sync_brings_stock_figures_in_line(client, db):
    r = client.post("/api/stock/sync")
    assert r.get_json()["success"], r.get_json()
    body = client.get("/api/stock/reconcile").get_json()["data"]
    off = [m for m in body["materials"] + body["oils"] if abs(m["difference"]) > 0.01]
    # Only materials with no inventory row at all can still differ
    assert all(m.get("stock_figure") == 0 for m in off), off
