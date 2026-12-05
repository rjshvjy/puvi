"""The app starts and its health endpoints answer against the test database."""


def test_app_imports_and_registers_transaction_manager():
    from app import app
    rules = {r.rule for r in app.url_map.iter_rules()}
    assert "/api/health" in rules
    assert "/api/transaction-manager/health" in rules


def test_health_endpoint(client):
    res = client.get("/api/health")
    assert res.status_code == 200


def test_transaction_manager_list_reads_purchases(client):
    res = client.get("/api/transaction-manager/purchases/list")
    assert res.status_code == 200, res.get_data(as_text=True)
    assert res.get_json()["success"] is True
