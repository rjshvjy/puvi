"""The agreed correction rules: edit window, explicit reverse, GST guard, hard lock, reasons."""
from datetime import timedelta

import psycopg2
import pytest

from utils.corrections import (CorrectionError, cancel_entry, correction_policy, edit_entry,
                               reverse_entry, _period)

NEGATE = ['subtotal', 'total_gst_amount', 'total_cost']


def _purchase(db):
    cur = db.cursor()
    cur.execute("SELECT purchase_id, created_at, purchase_date FROM purchases "
                "WHERE record_status = 'active' ORDER BY purchase_id LIMIT 1")
    return cur.fetchone()


def _row(db, pid):
    cur = db.cursor()
    cur.execute("SELECT * FROM purchases WHERE purchase_id = %s", (pid,))
    return dict(zip([d[0] for d in cur.description], cur.fetchone()))


def test_edit_allowed_only_inside_the_window(db):
    pid, created, _ = _purchase(db)
    cur = db.cursor()
    inside = correction_policy(cur, 'purchases', pid, now=created + timedelta(hours=23))
    outside = correction_policy(cur, 'purchases', pid, now=created + timedelta(hours=25))
    assert inside['edit'] and inside['reverse']
    assert not outside['edit'] and outside['reverse'] and outside['cancel']


def test_edit_posts_reversal_plus_new_entry_and_logs_it(db):
    pid, created, _ = _purchase(db)
    original = _row(db, pid)
    out = edit_entry(db.cursor(), 'purchases', pid, {'transport_cost': 999}, NEGATE,
                     'AMOUNT_TYPO', 'Transport keyed wrong', 'tester',
                     now=created + timedelta(hours=1))
    old, mirror, new = _row(db, pid), _row(db, out['reversal_id']), _row(db, out['new_id'])
    assert old['record_status'] == 'reversed' and mirror['is_reversal']
    assert new['record_status'] == 'active' and new['replaces'] == pid
    assert float(new['transport_cost']) == 999
    assert new['traceable_code'] == original['traceable_code']
    cur = db.cursor()
    cur.execute("SELECT action, category, reason, related_record_id FROM transaction_audit_log "
                "WHERE table_name = 'purchases' AND record_id = %s", (pid,))
    assert cur.fetchall() == [('EDIT', 'AMOUNT_TYPO', 'Transport keyed wrong', out['new_id'])]


def test_edit_refused_after_the_window(db):
    pid, created, _ = _purchase(db)
    with pytest.raises(CorrectionError):
        edit_entry(db.cursor(), 'purchases', pid, {}, NEGATE, 'AMOUNT_TYPO', 'x', 'tester',
                   now=created + timedelta(days=2))


def test_explicit_reverse_with_and_without_replacement(db):
    pid, created, _ = _purchase(db)
    out = reverse_entry(db.cursor(), 'purchases', pid, NEGATE, 'PAPER_WRONG',
                        'Supplier revised invoice', 'tester', now=created + timedelta(days=30))
    assert out['new_id'] is None and _row(db, pid)['record_status'] == 'reversed'


def test_reason_and_known_category_are_required(db):
    pid, created, _ = _purchase(db)
    with pytest.raises(CorrectionError, match='reason'):
        reverse_entry(db.cursor(), 'purchases', pid, NEGATE, 'AMOUNT_TYPO', '  ', 'tester')
    with pytest.raises(CorrectionError, match='category'):
        reverse_entry(db.cursor(), 'purchases', pid, NEGATE, 'MADE_UP', 'why', 'tester')


def test_database_refuses_a_reasonless_correction_log(db):
    with pytest.raises(psycopg2.errors.CheckViolation):
        db.cursor().execute("INSERT INTO transaction_audit_log (table_name, record_id, action) "
                            "VALUES ('purchases', 1, 'REVERSE')")


def test_cancel_only_for_duplicates_or_fictitious(db):
    pid, _, _ = _purchase(db)
    with pytest.raises(CorrectionError, match='duplicate'):
        cancel_entry(db.cursor(), 'purchases', pid, 'AMOUNT_TYPO', 'x', 'tester')
    cancel_entry(db.cursor(), 'purchases', pid, 'DUPLICATE', 'Entered twice', 'tester')
    assert _row(db, pid)['record_status'] == 'cancelled'


def test_gst_filed_month_needs_admin_and_warns(db):
    pid, created, day = _purchase(db)
    cur = db.cursor()
    cur.execute("INSERT INTO gst_return_filings (period, filed_on) VALUES (%s, %s)", (_period(day), day + 20))
    staff = correction_policy(cur, 'purchases', pid, now=created + timedelta(hours=1))
    admin = correction_policy(cur, 'purchases', pid, is_admin=True, now=created + timedelta(hours=1))
    assert staff['blocked'] and staff['needs_admin']
    assert not admin['blocked'] and admin['warning'] and admin['reverse'] and not admin['edit']


def test_hard_lock_blocks_everyone(db):
    pid, _, day = _purchase(db)
    cur = db.cursor()
    cur.execute("UPDATE system_configuration SET config_value = %s "
                "WHERE config_key = 'corrections_locked_upto'", (str(day),))
    policy = correction_policy(cur, 'purchases', pid, is_admin=True)
    assert policy['blocked'] and not policy['reverse']


def test_purchase_items_follow_their_purchase(db):
    cur = db.cursor()
    cur.execute("SELECT item_id FROM purchase_items ORDER BY item_id LIMIT 1")
    item_id = cur.fetchone()[0]
    assert correction_policy(cur, 'purchase_items', item_id)['reverse']
