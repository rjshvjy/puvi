#!/usr/bin/env bash
# Run the PUVI backend tests against a throwaway local Postgres.
# Usage: puvi-backend/puvi-backend-main/tests/run_tests.sh [pytest args]
# Starts a private Postgres on port 54329 (socket in /tmp) if PUVI_TEST_PG is unset.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -z "${PUVI_TEST_PG:-}" ]; then
  PGBIN="$(ls -d /usr/lib/postgresql/*/bin 2>/dev/null | sort -V | tail -1)"
  PGDATA="${PUVI_TEST_PGDATA:-/tmp/puvi-test-pgdata}"
  RUN_AS=""
  if [ "$(id -u)" = "0" ]; then RUN_AS="su postgres -c"; fi
  run() { if [ -n "$RUN_AS" ]; then su postgres -c "$*"; else sh -c "$*"; fi; }
  if [ ! -d "$PGDATA" ]; then
    mkdir -p "$PGDATA"; [ -n "$RUN_AS" ] && chown postgres "$PGDATA"
    run "$PGBIN/initdb -D $PGDATA -A trust -U postgres >/dev/null"
  fi
  if ! run "$PGBIN/pg_ctl -D $PGDATA status" >/dev/null 2>&1; then
    run "$PGBIN/pg_ctl -D $PGDATA -o '-p 54329 -k /tmp' -l $PGDATA/server.log start" >/dev/null
  fi
fi

export PUVI_DATABASE_URL="postgresql://invalid-test-placeholder@127.0.0.1:1/none"
python3 -m pytest tests -q "$@"
