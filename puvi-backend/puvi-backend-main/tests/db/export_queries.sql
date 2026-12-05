-- How tests/db/schema.sql and tests/db/seed.json were produced.
-- Run each query read-only against the live database (Supabase SQL editor or
-- connector) and save the single text/JSON value it returns.

-- 1. seed.json: every row of every public table, keyed by table name.
select json_object_agg(table_name, j) data from (
  select table_name,
         (xpath('/row/j/text()', query_to_xml(
            format('select coalesce(json_agg(t),''[]''::json) j from public.%I t', table_name),
            false, true, '')))[1]::text::json j
  from information_schema.tables
  where table_schema = 'public' and table_type = 'BASE TABLE') x;

-- 2. schema.sql: see the DDL generator in the PR that added this harness
--    (sequences, tables, sequence ownership, constraints, indexes, functions,
--    views, triggers, built with pg_get_constraintdef / pg_get_indexdef /
--    pg_get_functiondef / pg_get_viewdef / pg_get_triggerdef).
