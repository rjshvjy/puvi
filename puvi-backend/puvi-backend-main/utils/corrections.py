"""
Row-level building blocks for corrections.

The rule, taken from the farm app: a saved transaction row is never edited in
place and never deleted. It is reversed (a mirror row nets it to zero, usually
with a corrected replacement) or cancelled. supersede_row is kept for cases
where a replacement without a mirror row is wanted; the agreed rules below
use reversal. These
helpers handle the rows only; each module adds its own stock and cost effects
on top, inside the same database transaction.

Columns are read from the database catalog at run time, never typed by hand,
so a column added to a table later is carried over automatically. (The
September 2025 reversal code listed columns by hand and broke on one that did
not exist.)
"""

# Transaction tables that follow the correction model, and their primary keys.
CORRECTION_TABLES = {
    'purchases': 'purchase_id',
    'purchase_items': 'item_id',
    'material_writeoffs': 'writeoff_id',
    'batch': 'batch_id',
    'blend_batches': 'blend_id',
    'sku_production': 'production_id',
    'sku_outbound': 'outbound_id',
    'oil_cake_sales': 'sale_id',
}

RECORD_STATUSES = ('active', 'superseded', 'reversed', 'cancelled')

# Set fresh on every copy: never inherited from the source row.
SYSTEM_RESET = {
    'record_status': 'active',
    'replaces': None,
    'superseded_by': None,
    'reversal_of': None,
    'reversed_by': None,
    'is_reversal': False,
}

# Left to their column defaults on a copy (timestamps of the new row).
DEFAULTED = ('created_at',)


class CorrectionError(Exception):
    """A correction that the rules do not allow."""


def _cols(names):
    return ", ".join(f'"{n}"' for n in names)


def _pk(table):
    if table not in CORRECTION_TABLES:
        raise CorrectionError(f"{table} is not a correction-managed table")
    return CORRECTION_TABLES[table]


def table_columns(cur, table):
    """Every ordinary column of a table, in order (no generated or dropped columns)."""
    cur.execute("""
        SELECT attname FROM pg_attribute
        WHERE attrelid = %s::regclass AND attnum > 0
          AND NOT attisdropped AND attgenerated = ''
        ORDER BY attnum
    """, (f"public.{table}",))
    return [r[0] for r in cur.fetchall()]


def copy_row(cur, table, row_id, overrides=None):
    """
    Insert a copy of one row and return the new primary key.

    Every column is copied except the primary key, `created_at` (left to its
    default) and the correction pointers (reset). `overrides` sets columns on
    the new row; an unknown column name raises instead of being ignored.
    """
    pk = _pk(table)
    overrides = dict(overrides or {})
    columns = table_columns(cur, table)

    unknown = set(overrides) - set(columns)
    if unknown:
        raise CorrectionError(f"{table} has no column(s): {', '.join(sorted(unknown))}")
    if pk in overrides:
        raise CorrectionError(f"cannot set the primary key {pk} on a copy")

    cur.execute(f'SELECT * FROM public."{table}" WHERE "{pk}" = %s', (row_id,))
    row = cur.fetchone()
    if row is None:
        raise CorrectionError(f"{table} {row_id} not found")
    source = dict(zip([d[0] for d in cur.description], row))

    values = {}
    for col in columns:
        if col == pk or col in DEFAULTED:
            continue
        if col in overrides:
            values[col] = overrides[col]
        elif col in SYSTEM_RESET:
            values[col] = SYSTEM_RESET[col]
        else:
            values[col] = source[col]
    for col in DEFAULTED:  # an explicit override still wins
        if col in overrides:
            values[col] = overrides[col]

    cols = list(values)
    cur.execute(
        f'INSERT INTO public."{table}" ({_cols(cols)}) '
        f'VALUES ({", ".join(["%s"] * len(cols))}) RETURNING "{pk}"',
        [values[c] for c in cols],
    )
    return cur.fetchone()[0]


def _require_active(cur, table, row_id):
    pk = _pk(table)
    cur.execute(f'SELECT record_status FROM public."{table}" WHERE "{pk}" = %s FOR UPDATE', (row_id,))
    row = cur.fetchone()
    if row is None:
        raise CorrectionError(f"{table} {row_id} not found")
    if row[0] != 'active':
        raise CorrectionError(f"{table} {row_id} is {row[0]}; only an active row can be corrected")


def supersede_row(cur, table, row_id, changes):
    """
    Replace an active row with a corrected copy and return the new row's id.

    The new row keeps every value of the old one (including its business code)
    except `changes`. The old row is kept, marked superseded, and points at the
    new one. Use while the period is open.
    """
    _require_active(cur, table, row_id)
    pk = _pk(table)
    # Free the business code first: the live-row unique index would refuse two active rows.
    cur.execute(f'UPDATE public."{table}" SET record_status = %s WHERE "{pk}" = %s', ('superseded', row_id))
    new_id = copy_row(cur, table, row_id, {**changes, 'replaces': row_id})
    cur.execute(f'UPDATE public."{table}" SET superseded_by = %s WHERE "{pk}" = %s', (new_id, row_id))
    return new_id


def reverse_row(cur, table, row_id, negate, overrides=None):
    """
    Write a mirror row that nets an active row to zero and return its id.

    `negate` lists the numeric columns whose sign flips on the mirror. The
    original stays in the arithmetic, marked reversed and pointing at its
    mirror. Use after the period is locked, or for a date across financial years.
    """
    _require_active(cur, table, row_id)
    pk = _pk(table)
    cur.execute(f'SELECT {_cols(negate)} '
                f'FROM public."{table}" WHERE "{pk}" = %s', (row_id,))
    current = cur.fetchone()
    flipped = {c: (-v if v is not None else None) for c, v in zip(negate, current)}
    cur.execute(f'UPDATE public."{table}" SET record_status = %s WHERE "{pk}" = %s', ('reversed', row_id))
    mirror_id = copy_row(cur, table, row_id, {**(overrides or {}), **flipped, 'reversal_of': row_id,
                                              'is_reversal': True, 'record_status': 'reversed'})
    cur.execute(f'UPDATE public."{table}" SET reversed_by = %s WHERE "{pk}" = %s', (mirror_id, row_id))
    return mirror_id


def cancel_row(cur, table, row_id):
    """Mark an active row cancelled (a duplicate or fictitious entry). The row is kept."""
    _require_active(cur, table, row_id)
    pk = _pk(table)
    cur.execute(f'UPDATE public."{table}" SET record_status = %s WHERE "{pk}" = %s', ('cancelled', row_id))


# ============================================================================
# Correction rules (agreed with the owner, 05-12-2026)
#
#   1. Within the edit window (24 hours after entry, configurable) the user may
#      edit. The system posts a reversal plus a new entry; on screen it reads
#      as an edit.
#   2. After the window, corrections go through an explicit Reverse (with an
#      optional corrected replacement), or Cancel for a duplicate or an entry
#      that never happened.
#   3. Once a month's GST return is filed (gst_return_filings), entries that
#      carry GST (GST_TABLES) dated in that month can be corrected only by an
#      admin, after a warning.
#   4. Hard lock only when a year's accounts are finalised
#      (system_configuration.corrections_locked_upto). Nothing can be
#      corrected on or before that date.
#   Every correction carries a category and a written reason, and is logged
#   in transaction_audit_log.
#
# Who is an admin comes with sign-in (phase E). Until then callers pass
# is_admin explicitly; the API layer will take it from the signed-in user.
# ============================================================================

from datetime import datetime, timedelta, date as _date

# The column holding each table's business date (a day number). purchase_items
# takes its date and entry time from its parent purchase.
DATE_COLUMNS = {
    'purchases': 'purchase_date',
    'material_writeoffs': 'writeoff_date',
    'batch': 'production_date',
    'blend_batches': 'blend_date',
    'sku_production': 'production_date',
    'sku_outbound': 'outbound_date',
    'oil_cake_sales': 'sale_date',
}
PARENT = {'purchase_items': ('purchases', 'purchase_id')}

# Entries that carry GST. Only these need an admin once the month's GST return
# is filed (owner's decision, 05-12-2026). Production, blending, packing and
# transfers follow the edit window and the year-end lock only.
GST_TABLES = ('purchases', 'purchase_items', 'sku_outbound', 'oil_cake_sales', 'material_writeoffs')

CANCEL_CATEGORIES = ('DUPLICATE', 'FICTITIOUS')
DEFAULT_EDIT_WINDOW_HOURS = 24
EPOCH = _date(1970, 1, 1)


def _config(cur, key):
    cur.execute("SELECT config_value FROM system_configuration WHERE config_key = %s", (key,))
    row = cur.fetchone()
    return row[0] if row and row[0] not in (None, '') else None


def edit_window_hours(cur):
    value = _config(cur, 'correction_edit_window_hours')
    return int(value) if value is not None else DEFAULT_EDIT_WINDOW_HOURS


def hard_lock_day(cur):
    value = _config(cur, 'corrections_locked_upto')
    return int(value) if value is not None else None


def _entry_facts(cur, table, row_id):
    """(record_status, business day number, created_at, created_by) for a row."""
    pk = _pk(table)
    if table in PARENT:
        parent, fk = PARENT[table]
        cur.execute(f'''SELECT c.record_status, p."{DATE_COLUMNS[parent]}", p.created_at, p.created_by
                        FROM public."{table}" c JOIN public."{parent}" p ON p."{fk}" = c."{fk}"
                        WHERE c."{pk}" = %s''', (row_id,))
    else:
        cur.execute(f'''SELECT record_status, "{DATE_COLUMNS[table]}", created_at, created_by
                        FROM public."{table}" WHERE "{pk}" = %s''', (row_id,))
    row = cur.fetchone()
    if row is None:
        raise CorrectionError(f"{table} {row_id} not found")
    return row


def _period(day_number):
    d = EPOCH + timedelta(days=int(day_number))
    return f"{d.year:04d}-{d.month:02d}"


def correction_policy(cur, table, row_id, is_admin=False, now=None, role=None, user=None):
    """
    What may be done to this entry right now.

    role/user: the signed-in person's role and email. With a role, its powers
    apply: a viewer corrects nothing; an operator may only edit their own entry
    within the edit window; an accountant may also reverse and cancel; only an
    admin may touch a GST-filed month. Without a role (sign-in switched off)
    is_admin decides, as before.

    Returns {'edit', 'reverse', 'cancel': bool, 'needs_admin': bool,
             'warning': str|None, 'blocked': str|None}.
    """
    _pk(table)
    now = now or datetime.now()
    status, day, created_at, created_by = _entry_facts(cur, table, row_id)
    if role is not None:
        is_admin = role == 'admin'
    result = {'edit': False, 'reverse': False, 'cancel': False,
              'needs_admin': False, 'warning': None, 'blocked': None}

    if status != 'active':
        result['blocked'] = f"This entry is {status}; only an active entry can be corrected."
        return result

    lock = hard_lock_day(cur)
    if lock is not None and day is not None and int(day) <= lock:
        result['blocked'] = "The accounts for this period are finalised and locked."
        return result

    in_window = created_at is not None and now - created_at <= timedelta(hours=edit_window_hours(cur))

    if day is not None and table in GST_TABLES:
        period = _period(day)
        cur.execute("SELECT 1 FROM gst_return_filings WHERE period = %s", (period,))
        if cur.fetchone():
            result['needs_admin'] = True
            result['warning'] = (f"The GST return for {period} has been filed. "
                                 "A correction here may need the return to be amended.")
            if not is_admin:
                result['blocked'] = "Only an admin can correct an entry in a month whose GST return is filed."
                return result
            in_window = False  # filed months always go through an explicit reverse

    result['edit'] = in_window
    result['reverse'] = True
    result['cancel'] = True

    if role is not None:
        own = bool(user) and (created_by or '').strip().lower() == user.strip().lower()
        if role == 'viewer':
            result.update(edit=False, reverse=False, cancel=False,
                          blocked="Your role can view entries but not correct them.")
        elif role in ('operator', 'accountant'):
            result['edit'] = in_window and own
            if role == 'operator':
                result['reverse'] = result['cancel'] = False
                if not result['edit']:
                    result['blocked'] = ("You can edit only your own entries, within the first "
                                         f"{edit_window_hours(cur)} hours. Ask an accountant or "
                                         "admin to correct this one.")
    return result


def _require(policy, action):
    if policy['blocked']:
        raise CorrectionError(policy['blocked'])
    if not policy[action]:
        raise CorrectionError(f"{action} is not allowed for this entry now")


def _snapshot(cur, table, row_id):
    pk = _pk(table)
    cur.execute(f'SELECT * FROM public."{table}" WHERE "{pk}" = %s', (row_id,))
    return dict(zip([d[0] for d in cur.description], cur.fetchone()))


def validate_reason(cur, category, reason):
    """Every correction needs a known, active category and a written reason."""
    if not reason or not str(reason).strip():
        raise CorrectionError("A written reason is required for every correction")
    cur.execute("SELECT is_active FROM correction_categories WHERE code = %s", (category,))
    row = cur.fetchone()
    if not row or not row[0]:
        raise CorrectionError(f"Unknown or retired correction category: {category}")


def log_correction(cur, table, record_id, action, category, reason, user,
                   old_values=None, new_values=None, related_record_id=None, module=None):
    """Write one correction to transaction_audit_log. Category and reason are required."""
    import json
    validate_reason(cur, category, reason)
    changed = sorted(k for k in (new_values or {})
                     if old_values and k in old_values and str(old_values[k]) != str(new_values[k]))
    cur.execute("""
        INSERT INTO transaction_audit_log
            (table_name, record_id, action, module, changed_by, old_values, new_values,
             changed_fields, reason, category, related_record_id)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
        RETURNING audit_id
    """, (table, record_id, action, module, user,
          json.dumps(old_values, default=str) if old_values else None,
          json.dumps(new_values, default=str) if new_values else None,
          changed, reason.strip(), category, related_record_id))
    return cur.fetchone()[0]


def _reverse_and_replace(cur, table, row_id, changes, negate):
    mirror_id = reverse_row(cur, table, row_id, negate)
    new_id = None
    if changes is not None:
        new_id = copy_row(cur, table, row_id, {**changes, 'replaces': row_id})
    return mirror_id, new_id


def edit_entry(cur, table, row_id, changes, negate, category, reason, user, is_admin=False, now=None,
               role=None):
    """
    The user's edit within the edit window: a reversal plus a new entry
    carrying `changes`. Returns {'reversal_id', 'new_id'}.
    """
    validate_reason(cur, category, reason)
    _require(correction_policy(cur, table, row_id, is_admin, now, role, user), 'edit')
    before = _snapshot(cur, table, row_id)
    mirror_id, new_id = _reverse_and_replace(cur, table, row_id, changes, negate)
    log_correction(cur, table, row_id, 'EDIT', category, reason, user,
                   before, {**before, **changes}, related_record_id=new_id)
    return {'reversal_id': mirror_id, 'new_id': new_id}


def reverse_entry(cur, table, row_id, negate, category, reason, user,
                  changes=None, is_admin=False, now=None, role=None):
    """
    Explicit reverse after the edit window, optionally with a corrected
    replacement entry. Returns {'reversal_id', 'new_id' (or None)}.
    """
    validate_reason(cur, category, reason)
    _require(correction_policy(cur, table, row_id, is_admin, now, role, user), 'reverse')
    before = _snapshot(cur, table, row_id)
    mirror_id, new_id = _reverse_and_replace(cur, table, row_id, changes, negate)
    log_correction(cur, table, row_id, 'REVERSE', category, reason, user,
                   before, {**before, **(changes or {})}, related_record_id=new_id or mirror_id)
    return {'reversal_id': mirror_id, 'new_id': new_id}


def cancel_entry(cur, table, row_id, category, reason, user, is_admin=False, now=None, role=None):
    """Cancel a duplicate or an entry that never happened. The row is kept."""
    if category not in CANCEL_CATEGORIES:
        raise CorrectionError("Cancel is only for a duplicate entry or one that did not happen; "
                              "use Edit or Reverse for anything else")
    validate_reason(cur, category, reason)
    _require(correction_policy(cur, table, row_id, is_admin, now, role, user), 'cancel')
    cancel_row(cur, table, row_id)
    log_correction(cur, table, row_id, 'CANCEL', category, reason, user)
