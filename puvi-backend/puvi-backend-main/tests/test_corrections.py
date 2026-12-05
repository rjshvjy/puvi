"""Row-level correction helpers: supersede, reverse, cancel, copy."""
import psycopg2
import pytest

from utils.corrections import (CorrectionError, cancel_row, copy_row, reverse_row,
                               supersede_row, table_columns)


def _row(db, table, pk, row_id):
    cur = db.cursor()
    cur.execute(f'SELECT * FROM {table} WHERE {pk} = %s', (row_id,))
    return dict(zip([d[0] for d in cur.description], cur.fetchone()))


def _first(db, table, pk):
    cur = db.cursor()
    cur.execute(f"SELECT {pk} FROM {table} WHERE record_status = 'active' ORDER BY {pk} LIMIT 1")
    return cur.fetchone()[0]


def test_migration_adds_correction_columns_everywhere(db):
    from utils.corrections import CORRECTION_TABLES
    cur = db.cursor()
    for table in CORRECTION_TABLES:
        cols = set(table_columns(cur, table))
        assert {'record_status', 'replaces', 'superseded_by', 'reversal_of',
                'reversed_by', 'is_reversal'} <= cols, table


def test_copy_row_carries_every_column(db):
    pid = _first(db, 'purchases', 'purchase_id')
    cur = db.cursor()
    cur.execute("UPDATE purchases SET record_status = 'superseded' WHERE purchase_id = %s", (pid,))
    new_id = copy_row(cur, 'purchases', pid, {'invoice_ref': 'COPY-1'})
    old, new = _row(db, 'purchases', 'purchase_id', pid), _row(db, 'purchases', 'purchase_id', new_id)
    skip = {'purchase_id', 'created_at', 'invoice_ref', 'record_status', 'superseded_by'}
    assert {k: v for k, v in old.items() if k not in skip} == {k: v for k, v in new.items() if k not in skip}
    assert new['invoice_ref'] == 'COPY-1' and new['record_status'] == 'active'


def test_copy_row_refuses_unknown_columns(db):
    pid = _first(db, 'purchases', 'purchase_id')
    with pytest.raises(CorrectionError, match='reversal_reason'):
        copy_row(db.cursor(), 'purchases', pid, {'reversal_reason': 'typo'})


def test_supersede_keeps_the_code_and_links_both_rows(db):
    pid = _first(db, 'purchases', 'purchase_id')
    code = _row(db, 'purchases', 'purchase_id', pid)['traceable_code']
    new_id = supersede_row(db.cursor(), 'purchases', pid, {'transport_cost': 123})

    old, new = _row(db, 'purchases', 'purchase_id', pid), _row(db, 'purchases', 'purchase_id', new_id)
    assert old['record_status'] == 'superseded' and old['superseded_by'] == new_id
    assert new['record_status'] == 'active' and new['replaces'] == pid
    assert new['traceable_code'] == code and float(new['transport_cost']) == 123


def test_two_live_rows_cannot_share_a_code(db):
    cur = db.cursor()
    cur.execute("SELECT purchase_id, traceable_code FROM purchases "
                "WHERE record_status = 'active' AND traceable_code IS NOT NULL ORDER BY purchase_id LIMIT 2")
    (a, code_a), (b, _) = cur.fetchall()
    with pytest.raises(psycopg2.errors.UniqueViolation):
        cur.execute("UPDATE purchases SET traceable_code = %s WHERE purchase_id = %s", (code_a, b))


def test_reverse_writes_a_netting_mirror(db):
    pid = _first(db, 'purchases', 'purchase_id')
    original = _row(db, 'purchases', 'purchase_id', pid)
    mirror_id = reverse_row(db.cursor(), 'purchases', pid, ['subtotal', 'total_gst_amount', 'total_cost'])

    old, mirror = _row(db, 'purchases', 'purchase_id', pid), _row(db, 'purchases', 'purchase_id', mirror_id)
    assert old['record_status'] == 'reversed' and old['reversed_by'] == mirror_id
    assert mirror['is_reversal'] is True and mirror['reversal_of'] == pid
    for col in ('subtotal', 'total_gst_amount', 'total_cost'):
        assert original[col] + mirror[col] == 0


def test_only_active_rows_can_be_corrected(db):
    pid = _first(db, 'purchases', 'purchase_id')
    cancel_row(db.cursor(), 'purchases', pid)
    assert _row(db, 'purchases', 'purchase_id', pid)['record_status'] == 'cancelled'
    with pytest.raises(CorrectionError, match='cancelled'):
        supersede_row(db.cursor(), 'purchases', pid, {})


def test_unmanaged_tables_are_refused(db):
    with pytest.raises(CorrectionError):
        copy_row(db.cursor(), 'materials', 1)
