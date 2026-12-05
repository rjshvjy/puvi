-- 003: purchase corrections (session 3, 05-12-2026)
--
-- cost_corrections records where the value difference of a rate correction
-- went, for the part of the stock that had already been used:
--   'recomputed'  - pushed into the batches that used it (the stock made from
--                   it was unsold and the correction was in the same month)
--   'period_line' - shown as a cost-corrections line in the month of the
--                   correction (anything sold, or the month has passed)
-- The share still in stock is revalued in inventory and is not recorded here.

CREATE TABLE IF NOT EXISTS cost_corrections (
    correction_id   serial PRIMARY KEY,
    correction_day  integer NOT NULL,            -- day number, like every PUVI date
    period          char(7) NOT NULL,            -- 'YYYY-MM' of correction_day
    source_table    varchar(50) NOT NULL,
    source_id       integer NOT NULL,            -- the corrected (original) entry
    replacement_id  integer,                     -- its corrected replacement, if any
    material_id     integer REFERENCES materials(material_id),
    batch_id        integer REFERENCES batch(batch_id),
    quantity        numeric(12,3) NOT NULL,      -- used quantity the difference applies to
    amount          numeric(12,2) NOT NULL,      -- + cost went up, - cost went down
    treatment       varchar(20) NOT NULL CHECK (treatment IN ('recomputed', 'period_line')),
    note            text,
    created_by      varchar(100),
    created_at      timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS cost_corrections_period_idx ON cost_corrections (period);
CREATE INDEX IF NOT EXISTS cost_corrections_source_idx ON cost_corrections (source_table, source_id);

ALTER TABLE cost_corrections ENABLE ROW LEVEL SECURITY;
