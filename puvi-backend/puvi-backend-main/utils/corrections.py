"""
Row-level building blocks for corrections.

The rule, taken from the farm app: a saved transaction row is never edited in
place and never deleted. It is superseded (old row kept, pointing at its
replacement), reversed (a mirror row nets it to zero), or cancelled. These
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


def reverse_row(cur, table, row_id, negate):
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
    mirror_id = copy_row(cur, table, row_id, {**flipped, 'reversal_of': row_id, 'is_reversal': True,
                                              'record_status': 'reversed'})
    cur.execute(f'UPDATE public."{table}" SET reversed_by = %s WHERE "{pk}" = %s', (mirror_id, row_id))
    return mirror_id


def cancel_row(cur, table, row_id):
    """Mark an active row cancelled (a duplicate or fictitious entry). The row is kept."""
    _require_active(cur, table, row_id)
    pk = _pk(table)
    cur.execute(f'UPDATE public."{table}" SET record_status = %s WHERE "{pk}" = %s', ('cancelled', row_id))
