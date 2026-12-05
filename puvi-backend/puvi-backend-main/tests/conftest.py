"""
Local test harness for the PUVI backend.

Builds a throwaway Postgres database from tests/db/schema.sql (a snapshot of
the live schema) and tests/db/seed.json (the live test data), then gives each
test its own fresh copy, cloned from a template so every test starts from the
same known state. Nothing here touches the live database.

Needs a local Postgres server. tests/run_tests.sh starts one; or point
PUVI_TEST_PG at any server you can create databases on, e.g.
    PUVI_TEST_PG="postgresql://postgres@localhost:5432/postgres"
"""
import json
import os
import sys
import uuid
from pathlib import Path

import psycopg2
import pytest

# Never let a test fall back to the live database: config.py only uses its
# built-in URL when PUVI_DATABASE_URL is unset.
os.environ.setdefault("PUVI_DATABASE_URL", "postgresql://invalid-test-placeholder@127.0.0.1:1/none")

HERE = Path(__file__).resolve().parent
BACKEND = HERE.parent
sys.path.insert(0, str(BACKEND))

ADMIN_URL = os.environ.get(
    "PUVI_TEST_PG", "postgresql://postgres@/postgres?host=/tmp&port=54329"
)
TEMPLATE = "puvi_test_template"


def _url_for(dbname):
    base, _, query = ADMIN_URL.partition("?")
    base = base.rsplit("/", 1)[0] + "/" + dbname
    return base + ("?" + query if query else "")


def _admin():
    conn = psycopg2.connect(ADMIN_URL)
    conn.autocommit = True
    return conn


def _build_template():
    admin = _admin()
    cur = admin.cursor()
    cur.execute("SELECT 1 FROM pg_database WHERE datname = %s", (TEMPLATE,))
    if cur.fetchone():
        cur.execute(f'ALTER DATABASE "{TEMPLATE}" IS_TEMPLATE false')
        cur.execute(f'DROP DATABASE "{TEMPLATE}"')
    cur.execute(f'CREATE DATABASE "{TEMPLATE}"')
    admin.close()

    conn = psycopg2.connect(_url_for(TEMPLATE))
    conn.autocommit = True
    cur = conn.cursor()
    cur.execute('CREATE EXTENSION IF NOT EXISTS "uuid-ossp"')
    cur.execute("CREATE EXTENSION IF NOT EXISTS pgcrypto")
    cur.execute((HERE / "db" / "schema.sql").read_text())

    seed = json.loads((HERE / "db" / "seed.json").read_text())
    cur.execute("SET session_replication_role = replica")  # skip FK/trigger order
    for table, rows in seed.items():
        cur.execute(
            """SELECT attname FROM pg_attribute
               WHERE attrelid = %s::regclass AND attnum > 0
                 AND NOT attisdropped AND attgenerated = ''""",
            (f"public.{table}",),
        )
        # Only columns the seed carries, so columns added later take their defaults.
        present = set(rows[0])
        cols = ", ".join(f'"{r[0]}"' for r in cur.fetchall() if r[0] in present)
        cur.execute(
            f'INSERT INTO public."{table}" ({cols}) '
            f'SELECT {cols} FROM json_populate_recordset(NULL::public."{table}", %s)',
            (json.dumps(rows),),
        )
    cur.execute("SET session_replication_role = origin")

    # Move every owned sequence past the seeded rows.
    cur.execute(
        """SELECT s.relname, t.relname, a.attname
           FROM pg_depend d
           JOIN pg_class s ON s.oid = d.objid AND s.relkind = 'S'
           JOIN pg_class t ON t.oid = d.refobjid
           JOIN pg_attribute a ON a.attrelid = t.oid AND a.attnum = d.refobjsubid
           WHERE d.deptype = 'a'"""
    )
    for seq, table, col in cur.fetchall():
        cur.execute(
            f'SELECT setval(%s, COALESCE((SELECT MAX("{col}") FROM public."{table}"), 0) + 1, false)',
            (f"public.{seq}",),
        )
    # Then the migrations, in order, as they were run on the live database
    # after this data existed. Each one is idempotent.
    for migration in sorted((BACKEND / "migrations").glob("*.sql")):
        cur.execute(migration.read_text())
    conn.close()

    admin = _admin()
    admin.cursor().execute(f'ALTER DATABASE "{TEMPLATE}" IS_TEMPLATE true')
    admin.close()


@pytest.fixture(scope="session")
def template_db():
    _build_template()
    return TEMPLATE


@pytest.fixture
def db_url(template_db, monkeypatch):
    """A fresh database cloned from the template, used by the app for one test."""
    name = "puvi_t_" + uuid.uuid4().hex[:10]
    admin = _admin()
    admin.cursor().execute(f'CREATE DATABASE "{name}" TEMPLATE "{template_db}"')
    admin.close()
    url = _url_for(name)

    import config
    import db_utils
    monkeypatch.setattr(config, "DB_URL", url)
    monkeypatch.setattr(db_utils, "DB_URL", url)

    yield url

    admin = _admin()
    admin.cursor().execute(f'DROP DATABASE IF EXISTS "{name}" WITH (FORCE)')
    admin.close()


@pytest.fixture
def db(db_url):
    """A psycopg2 connection to this test's database, for setup and checks."""
    conn = psycopg2.connect(db_url)
    conn.autocommit = True
    yield conn
    conn.close()


@pytest.fixture
def client(db_url):
    """Flask test client wired to this test's database."""
    from app import app
    app.config["TESTING"] = True
    with app.test_client() as c:
        yield c
