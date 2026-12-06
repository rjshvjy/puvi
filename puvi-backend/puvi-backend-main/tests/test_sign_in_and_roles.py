"""Sign-in (Google via Supabase) and the four roles."""
import pytest

import utils.auth as auth
from utils.purchase_corrections import today_day

PEOPLE = {
    "tok-admin": ("admin@example.com", "admin"),
    "tok-acct": ("acct@example.com", "accountant"),
    "tok-op": ("op@example.com", "operator"),
    "tok-op2": ("op2@example.com", "operator"),
    "tok-view": ("view@example.com", "viewer"),
}


@pytest.fixture
def signed(db, monkeypatch):
    """Sign-in switched on, Supabase replaced by a table of test tokens, five people on the list."""
    monkeypatch.setenv("PUVI_AUTH", "on")
    monkeypatch.setattr(auth, "email_for_token",
                        lambda t: PEOPLE[t][0] if t in PEOPLE else ("stranger@example.com" if t == "tok-stranger" else None))
    cur = db.cursor()
    for email, role in PEOPLE.values():
        cur.execute("INSERT INTO app_users (email, full_name, role) VALUES (%s, %s, %s)",
                    (email, email.split("@")[0], role))
    return db


def h(token):
    return {"Authorization": f"Bearer {token}"}


def _purchase(db):
    cur = db.cursor()
    cur.execute("""SELECT m.material_id, m.supplier_id, m.gst_rate FROM materials m
                   JOIN suppliers s ON s.supplier_id = m.supplier_id
                   JOIN inventory i ON i.material_id = m.material_id
                   WHERE m.short_code IS NOT NULL AND s.short_code IS NOT NULL
                   ORDER BY m.material_id LIMIT 1""")
    material_id, supplier_id, gst = cur.fetchone()
    return {"supplier_id": supplier_id, "invoice_ref": "ROLE-TEST", "purchase_date": today_day(),
            "items": [{"material_id": material_id, "quantity": "10", "rate": "50", "gst_rate": str(gst)}],
            "created_by": "someone typed this"}


def _category(db):
    cur = db.cursor()
    cur.execute("SELECT code FROM correction_categories WHERE is_active "
                "AND code NOT IN ('DUPLICATE','FICTITIOUS') ORDER BY code LIMIT 1")
    return cur.fetchone()[0]


def test_without_sign_in_only_public_requests_pass(client, signed):
    assert client.get("/api/purchase_history").status_code == 401
    assert client.get("/api/health").status_code == 200
    cfg = client.get("/api/auth/config").get_json()["data"]
    assert cfg["auth_required"] is True and cfg["supabase_url"]
    assert client.get("/api/purchase_history", headers=h("tok-expired")).status_code == 401


def test_a_google_account_not_on_the_list_is_refused(client, signed):
    r = client.get("/api/purchase_history", headers=h("tok-stranger"))
    assert r.status_code == 403 and "Ask an admin" in r.get_json()["error"]
    signed.cursor().execute("UPDATE app_users SET is_active = false WHERE email = 'op@example.com'")
    assert client.get("/api/purchase_history", headers=h("tok-op")).status_code == 403


def test_viewer_reads_but_cannot_change(client, signed):
    assert client.get("/api/purchase_history", headers=h("tok-view")).status_code == 200
    r = client.post("/api/add_purchase", json=_purchase(signed), headers=h("tok-view"))
    assert r.status_code == 403


def test_entries_record_the_signed_in_person_not_what_the_screen_sent(client, signed):
    r = client.post("/api/add_purchase", json=_purchase(signed), headers=h("tok-op"))
    assert r.status_code in (200, 201), r.get_json()
    cur = signed.cursor()
    cur.execute("SELECT created_by FROM purchases WHERE purchase_id = %s", (r.get_json()["purchase_id"],))
    assert cur.fetchone()[0] == "op@example.com"
    me = client.get("/api/auth/me", headers=h("tok-op")).get_json()["data"]
    assert me["role"] == "operator" and me["email"] == "op@example.com"


def test_operator_edits_own_entry_only_and_never_reverses(client, signed):
    pid = client.post("/api/add_purchase", json=_purchase(signed), headers=h("tok-op")).get_json()["purchase_id"]

    own = client.get(f"/api/purchases/{pid}/entry", headers=h("tok-op")).get_json()["data"]["policy"]
    assert own["edit"] is True and own["reverse"] is False and own["cancel"] is False

    other = client.get(f"/api/purchases/{pid}/entry", headers=h("tok-op2")).get_json()["data"]["policy"]
    assert other["edit"] is False and other["blocked"]
    r = client.post(f"/api/purchases/{pid}/correct", headers=h("tok-op2"),
                    json={"action": "reverse", "category": _category(signed), "reason": "test"})
    assert r.status_code == 400 and "only your own" in r.get_json()["error"]


def test_accountant_reverses_others_entries_but_does_not_edit_them(client, signed):
    pid = client.post("/api/add_purchase", json=_purchase(signed), headers=h("tok-op")).get_json()["purchase_id"]
    pol = client.get(f"/api/purchases/{pid}/entry", headers=h("tok-acct")).get_json()["data"]["policy"]
    assert pol["edit"] is False and pol["reverse"] is True and pol["cancel"] is True

    cur = signed.cursor()
    category = _category(signed)
    r = client.post(f"/api/purchases/{pid}/correct", headers=h("tok-acct"),
                    json={"action": "reverse", "category": category, "reason": "wrong supplier", "user": "typed"})
    assert r.status_code == 200, r.get_json()
    cur.execute("SELECT changed_by FROM transaction_audit_log WHERE table_name = 'purchases' AND record_id = %s", (pid,))
    assert cur.fetchone()[0] == "acct@example.com"


def test_only_admins_manage_users_and_the_last_admin_stays(client, signed):
    assert client.get("/api/users", headers=h("tok-acct")).status_code == 403
    r = client.post("/api/users", json={"email": "New.Person@Gmail.com", "full_name": "New", "role": "operator"},
                    headers=h("tok-admin"))
    assert r.status_code == 201 and r.get_json()["data"]["email"] == "new.person@gmail.com"
    assert client.post("/api/users", json={"email": "new.person@gmail.com", "role": "viewer"},
                       headers=h("tok-admin")).status_code == 400
    assert client.post("/api/users", json={"email": "x@y.com", "role": "boss"},
                       headers=h("tok-admin")).status_code == 400

    users = client.get("/api/users", headers=h("tok-admin")).get_json()["data"]
    admin_id = next(u["user_id"] for u in users if u["email"] == "admin@example.com")
    r = client.post(f"/api/users/{admin_id}", json={"role": "viewer"}, headers=h("tok-admin"))
    assert r.status_code == 400   # the only admin, and themselves
    op_id = next(u["user_id"] for u in users if u["email"] == "op@example.com")
    r = client.post(f"/api/users/{op_id}", json={"role": "accountant"}, headers=h("tok-admin"))
    assert r.status_code == 200 and r.get_json()["data"]["role"] == "accountant"


def test_sign_in_switched_off_keeps_the_api_open(client, db, monkeypatch):
    monkeypatch.delenv("PUVI_AUTH", raising=False)
    assert client.get("/api/purchase_history").status_code == 200
    assert client.get("/api/auth/config").get_json()["data"]["auth_required"] is False
