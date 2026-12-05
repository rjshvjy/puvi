"""Lists and summaries show only live rows: superseded, reversed and cancelled entries drop out."""
from datetime import timedelta

from utils.corrections import cancel_entry, reverse_entry

NEGATE = ['subtotal', 'total_gst_amount', 'total_cost']


def _history(client):
    res = client.get('/api/purchase_history')
    assert res.status_code == 200
    return res.get_json()


def _first_purchase(db):
    cur = db.cursor()
    cur.execute("SELECT purchase_id, created_at FROM purchases "
                "WHERE record_status = 'active' ORDER BY purchase_id LIMIT 1")
    return cur.fetchone()


def test_cancelled_purchase_leaves_history_and_totals(client, db):
    before = _history(client)
    pid, created = _first_purchase(db)
    cancel_entry(db.cursor(), 'purchases', pid, 'DUPLICATE', 'Entered twice', 'tester',
                 now=created + timedelta(days=3))
    after = _history(client)
    assert after['count'] == before['count'] - 1
    assert pid not in [p['purchase_id'] for p in after['purchases']]
    assert after['summary']['total_purchases'] == before['summary']['total_purchases'] - 1


def test_reversal_with_replacement_shows_one_live_row(client, db):
    before = _history(client)
    pid, created = _first_purchase(db)
    out = reverse_entry(db.cursor(), 'purchases', pid, NEGATE, 'AMOUNT_TYPO',
                        'Transport keyed wrong', 'tester', changes={'transport_cost': 10},
                        now=created + timedelta(days=3))
    after = _history(client)
    ids = [p['purchase_id'] for p in after['purchases']]
    assert after['count'] == before['count']
    assert pid not in ids
    assert out['new_id'] in ids


def test_dashboard_counts_ignore_dead_rows(client, db):
    def purchases():
        res = client.get('/api/system_info')
        assert res.status_code == 200
        return res.get_json()['statistics']['purchases']
    before = purchases()
    pid, created = _first_purchase(db)
    cancel_entry(db.cursor(), 'purchases', pid, 'DUPLICATE', 'Entered twice', 'tester',
                 now=created + timedelta(days=3))
    assert purchases() == before - 1
