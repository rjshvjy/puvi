-- 002_correction_rules.sql
-- Every correction carries a category and a written reason, and is logged
-- (farm app section 6: "every correction demands written evidence").
-- Plus the two switches the correction rules read. Idempotent.

CREATE TABLE IF NOT EXISTS public.correction_categories (
  code        varchar(30) PRIMARY KEY,
  label       varchar(100) NOT NULL,
  description text,
  sort_order  integer NOT NULL DEFAULT 0,
  is_active   boolean NOT NULL DEFAULT true,
  created_at  timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);

-- The farm app's ten categories, worded for oil manufacturing.
INSERT INTO public.correction_categories (code, label, description, sort_order) VALUES
  ('AMOUNT_TYPO',    'Wrong amount or rate',      'A rate, price, charge or tax figure was keyed wrongly.', 10),
  ('QTY_AMEND',      'Wrong quantity',            'A quantity or weight was keyed wrongly.', 20),
  ('WRONG_ITEM',     'Wrong material or oil',     'The wrong material, oil type, SKU or category was picked.', 30),
  ('WRONG_PARTY',    'Wrong supplier or customer','The entry was booked against the wrong party or location.', 40),
  ('WRONG_DATE',     'Wrong date',                'The entry date was keyed wrongly.', 50),
  ('PAPER_WRONG',    'Paper document was wrong',  'The invoice, slip or challan itself was wrong; entry follows the corrected paper.', 60),
  ('DUPLICATE',      'Duplicate entry',           'The same transaction was entered twice.', 70),
  ('FICTITIOUS',     'Did not happen',            'The entry records something that never took place.', 80),
  ('QUICK_EDIT',     'Edit within the edit window','Changed by the user soon after entry; posted as a reversal plus a new entry.', 90),
  ('POST_LOCK',      'Correction after lock',     'A correction to a period that has been locked.', 100)
ON CONFLICT (code) DO NOTHING;

ALTER TABLE public.transaction_audit_log
  ADD COLUMN IF NOT EXISTS category varchar(30) REFERENCES public.correction_categories(code),
  ADD COLUMN IF NOT EXISTS related_record_id integer;

-- Allowed actions: the original five plus the correction actions.
ALTER TABLE public.transaction_audit_log DROP CONSTRAINT IF EXISTS transaction_audit_log_action_check;
ALTER TABLE public.transaction_audit_log ADD CONSTRAINT transaction_audit_log_action_check
  CHECK (action IN ('CREATE', 'UPDATE', 'DELETE', 'SOFT_DELETE', 'RESTORE',
                    'EDIT', 'REVERSE', 'CANCEL', 'SUPERSEDE'));

-- Correction actions must say why.
ALTER TABLE public.transaction_audit_log DROP CONSTRAINT IF EXISTS transaction_audit_log_correction_reason_check;
ALTER TABLE public.transaction_audit_log ADD CONSTRAINT transaction_audit_log_correction_reason_check
  CHECK (action NOT IN ('EDIT', 'REVERSE', 'CANCEL', 'SUPERSEDE')
         OR (category IS NOT NULL AND reason IS NOT NULL AND length(btrim(reason)) > 0));

CREATE INDEX IF NOT EXISTS transaction_audit_log_record_idx
  ON public.transaction_audit_log (table_name, record_id);

-- Months whose GST return has been filed. Entries dated in a filed month can
-- be corrected only by an admin, after a warning (soft guard agreed 05-12-2026).
CREATE TABLE IF NOT EXISTS public.gst_return_filings (
  period      char(7) PRIMARY KEY CHECK (period ~ '^[0-9]{4}-[0-9]{2}$'),  -- 'YYYY-MM'
  filed_on    integer NOT NULL,          -- day number (days since 1970-01-01)
  filed_by    varchar(100),
  notes       text,
  created_at  timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);

-- Switches read by utils/corrections.py.
--   correction_edit_window_hours: how long after entry a user may simply edit.
--   corrections_locked_upto: day number; the hard lock, set only when a
--     year's accounts are finalised. Entries dated on or before it cannot be
--     corrected at all. Empty = no hard lock (current setting).
INSERT INTO public.system_configuration (config_key, config_value, config_type, description)
SELECT 'correction_edit_window_hours', '24', 'integer',
       'Hours after entry during which the user can edit; posted as a reversal plus a new entry'
WHERE NOT EXISTS (SELECT 1 FROM public.system_configuration WHERE config_key = 'correction_edit_window_hours');
INSERT INTO public.system_configuration (config_key, config_value, config_type, description)
SELECT 'corrections_locked_upto', NULL, 'integer',
       'Hard lock: entries dated on or before this day number cannot be corrected. Set when a year''s accounts are finalised. Empty means no lock.'
WHERE NOT EXISTS (SELECT 1 FROM public.system_configuration WHERE config_key = 'corrections_locked_upto');

-- New tables are closed to the browser-facing API keys; the backend connects
-- as a privileged role and is unaffected (farm app section 27).
ALTER TABLE public.correction_categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gst_return_filings ENABLE ROW LEVEL SECURITY;
