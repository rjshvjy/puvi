-- 001_correction_groundwork.sql
-- Correction groundwork, following the farm app's rule that a saved row is
-- never edited or deleted (Farm_Accounts_Requirements.md section 6).
--
-- Every transaction table gets:
--   record_status  active | superseded | reversed | cancelled
--                  Kept apart from the existing `status` column, which on some
--                  tables is a business state (e.g. sku_outbound 'delivered').
--   replaces       the row this one replaced (on a supersede)
--   superseded_by  the row that replaced this one
--   reversal_of    on a mirror row: the row it reverses
--   reversed_by    on a reversed row: its mirror row
--   is_reversal    true on mirror rows
--
-- Business codes (traceable codes, batch/blend/production/outbound codes) stay
-- unique among live rows only, so a superseding row can keep the original's
-- code, as the farm app keeps the voucher number.
--
-- Rows soft-deleted under the old model (status = 'deleted') become cancelled.
-- Idempotent: safe to run more than once.


-- purchases
ALTER TABLE public.purchases
  ADD COLUMN IF NOT EXISTS record_status varchar(20) NOT NULL DEFAULT 'active',
  ADD COLUMN IF NOT EXISTS replaces integer REFERENCES public.purchases(purchase_id),
  ADD COLUMN IF NOT EXISTS superseded_by integer REFERENCES public.purchases(purchase_id),
  ADD COLUMN IF NOT EXISTS reversal_of integer REFERENCES public.purchases(purchase_id),
  ADD COLUMN IF NOT EXISTS reversed_by integer REFERENCES public.purchases(purchase_id),
  ADD COLUMN IF NOT EXISTS is_reversal boolean DEFAULT false;
ALTER TABLE public.purchases DROP CONSTRAINT IF EXISTS purchases_record_status_check;
ALTER TABLE public.purchases ADD CONSTRAINT purchases_record_status_check
  CHECK (record_status IN ('active', 'superseded', 'reversed', 'cancelled'));
UPDATE public.purchases SET record_status = 'cancelled'
  WHERE status = 'deleted' AND record_status = 'active';

-- purchase_items
ALTER TABLE public.purchase_items
  ADD COLUMN IF NOT EXISTS record_status varchar(20) NOT NULL DEFAULT 'active',
  ADD COLUMN IF NOT EXISTS replaces integer REFERENCES public.purchase_items(item_id),
  ADD COLUMN IF NOT EXISTS superseded_by integer REFERENCES public.purchase_items(item_id),
  ADD COLUMN IF NOT EXISTS reversal_of integer REFERENCES public.purchase_items(item_id),
  ADD COLUMN IF NOT EXISTS reversed_by integer REFERENCES public.purchase_items(item_id),
  ADD COLUMN IF NOT EXISTS is_reversal boolean DEFAULT false;
ALTER TABLE public.purchase_items DROP CONSTRAINT IF EXISTS purchase_items_record_status_check;
ALTER TABLE public.purchase_items ADD CONSTRAINT purchase_items_record_status_check
  CHECK (record_status IN ('active', 'superseded', 'reversed', 'cancelled'));
UPDATE public.purchase_items SET record_status = 'cancelled'
  WHERE status = 'deleted' AND record_status = 'active';

-- material_writeoffs
ALTER TABLE public.material_writeoffs
  ADD COLUMN IF NOT EXISTS record_status varchar(20) NOT NULL DEFAULT 'active',
  ADD COLUMN IF NOT EXISTS replaces integer REFERENCES public.material_writeoffs(writeoff_id),
  ADD COLUMN IF NOT EXISTS superseded_by integer REFERENCES public.material_writeoffs(writeoff_id),
  ADD COLUMN IF NOT EXISTS reversal_of integer REFERENCES public.material_writeoffs(writeoff_id),
  ADD COLUMN IF NOT EXISTS reversed_by integer REFERENCES public.material_writeoffs(writeoff_id),
  ADD COLUMN IF NOT EXISTS is_reversal boolean DEFAULT false;
ALTER TABLE public.material_writeoffs DROP CONSTRAINT IF EXISTS material_writeoffs_record_status_check;
ALTER TABLE public.material_writeoffs ADD CONSTRAINT material_writeoffs_record_status_check
  CHECK (record_status IN ('active', 'superseded', 'reversed', 'cancelled'));
UPDATE public.material_writeoffs SET record_status = 'cancelled'
  WHERE status = 'deleted' AND record_status = 'active';

-- batch
ALTER TABLE public.batch
  ADD COLUMN IF NOT EXISTS record_status varchar(20) NOT NULL DEFAULT 'active',
  ADD COLUMN IF NOT EXISTS replaces integer REFERENCES public.batch(batch_id),
  ADD COLUMN IF NOT EXISTS superseded_by integer REFERENCES public.batch(batch_id),
  ADD COLUMN IF NOT EXISTS reversal_of integer REFERENCES public.batch(batch_id),
  ADD COLUMN IF NOT EXISTS reversed_by integer REFERENCES public.batch(batch_id),
  ADD COLUMN IF NOT EXISTS is_reversal boolean DEFAULT false;
ALTER TABLE public.batch DROP CONSTRAINT IF EXISTS batch_record_status_check;
ALTER TABLE public.batch ADD CONSTRAINT batch_record_status_check
  CHECK (record_status IN ('active', 'superseded', 'reversed', 'cancelled'));
UPDATE public.batch SET record_status = 'cancelled'
  WHERE status = 'deleted' AND record_status = 'active';

-- blend_batches
ALTER TABLE public.blend_batches
  ADD COLUMN IF NOT EXISTS record_status varchar(20) NOT NULL DEFAULT 'active',
  ADD COLUMN IF NOT EXISTS replaces integer REFERENCES public.blend_batches(blend_id),
  ADD COLUMN IF NOT EXISTS superseded_by integer REFERENCES public.blend_batches(blend_id),
  ADD COLUMN IF NOT EXISTS reversal_of integer REFERENCES public.blend_batches(blend_id),
  ADD COLUMN IF NOT EXISTS reversed_by integer REFERENCES public.blend_batches(blend_id),
  ADD COLUMN IF NOT EXISTS is_reversal boolean DEFAULT false;
ALTER TABLE public.blend_batches DROP CONSTRAINT IF EXISTS blend_batches_record_status_check;
ALTER TABLE public.blend_batches ADD CONSTRAINT blend_batches_record_status_check
  CHECK (record_status IN ('active', 'superseded', 'reversed', 'cancelled'));
UPDATE public.blend_batches SET record_status = 'cancelled'
  WHERE status = 'deleted' AND record_status = 'active';

-- sku_production
ALTER TABLE public.sku_production
  ADD COLUMN IF NOT EXISTS record_status varchar(20) NOT NULL DEFAULT 'active',
  ADD COLUMN IF NOT EXISTS replaces integer REFERENCES public.sku_production(production_id),
  ADD COLUMN IF NOT EXISTS superseded_by integer REFERENCES public.sku_production(production_id),
  ADD COLUMN IF NOT EXISTS reversal_of integer REFERENCES public.sku_production(production_id),
  ADD COLUMN IF NOT EXISTS reversed_by integer REFERENCES public.sku_production(production_id),
  ADD COLUMN IF NOT EXISTS is_reversal boolean DEFAULT false;
ALTER TABLE public.sku_production DROP CONSTRAINT IF EXISTS sku_production_record_status_check;
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_record_status_check
  CHECK (record_status IN ('active', 'superseded', 'reversed', 'cancelled'));
UPDATE public.sku_production SET record_status = 'cancelled'
  WHERE status = 'deleted' AND record_status = 'active';

-- sku_outbound
ALTER TABLE public.sku_outbound
  ADD COLUMN IF NOT EXISTS record_status varchar(20) NOT NULL DEFAULT 'active',
  ADD COLUMN IF NOT EXISTS replaces integer REFERENCES public.sku_outbound(outbound_id),
  ADD COLUMN IF NOT EXISTS superseded_by integer REFERENCES public.sku_outbound(outbound_id),
  ADD COLUMN IF NOT EXISTS reversal_of integer REFERENCES public.sku_outbound(outbound_id),
  ADD COLUMN IF NOT EXISTS reversed_by integer REFERENCES public.sku_outbound(outbound_id),
  ADD COLUMN IF NOT EXISTS is_reversal boolean DEFAULT false;
ALTER TABLE public.sku_outbound DROP CONSTRAINT IF EXISTS sku_outbound_record_status_check;
ALTER TABLE public.sku_outbound ADD CONSTRAINT sku_outbound_record_status_check
  CHECK (record_status IN ('active', 'superseded', 'reversed', 'cancelled'));
UPDATE public.sku_outbound SET record_status = 'cancelled'
  WHERE status = 'deleted' AND record_status = 'active';

-- oil_cake_sales
ALTER TABLE public.oil_cake_sales
  ADD COLUMN IF NOT EXISTS record_status varchar(20) NOT NULL DEFAULT 'active',
  ADD COLUMN IF NOT EXISTS replaces integer REFERENCES public.oil_cake_sales(sale_id),
  ADD COLUMN IF NOT EXISTS superseded_by integer REFERENCES public.oil_cake_sales(sale_id),
  ADD COLUMN IF NOT EXISTS reversal_of integer REFERENCES public.oil_cake_sales(sale_id),
  ADD COLUMN IF NOT EXISTS reversed_by integer REFERENCES public.oil_cake_sales(sale_id),
  ADD COLUMN IF NOT EXISTS is_reversal boolean DEFAULT false;
ALTER TABLE public.oil_cake_sales DROP CONSTRAINT IF EXISTS oil_cake_sales_record_status_check;
ALTER TABLE public.oil_cake_sales ADD CONSTRAINT oil_cake_sales_record_status_check
  CHECK (record_status IN ('active', 'superseded', 'reversed', 'cancelled'));
UPDATE public.oil_cake_sales SET record_status = 'cancelled'
  WHERE status = 'deleted' AND record_status = 'active';

-- Business codes: unique among live rows only
ALTER TABLE public.purchases DROP CONSTRAINT IF EXISTS purchases_traceable_code_key;
CREATE UNIQUE INDEX IF NOT EXISTS purchases_traceable_code_key ON public.purchases (traceable_code)
  WHERE record_status = 'active' AND is_reversal IS NOT TRUE;
ALTER TABLE public.batch DROP CONSTRAINT IF EXISTS batch_batch_code_key;
CREATE UNIQUE INDEX IF NOT EXISTS batch_batch_code_key ON public.batch (batch_code)
  WHERE record_status = 'active' AND is_reversal IS NOT TRUE;
ALTER TABLE public.batch DROP CONSTRAINT IF EXISTS batch_traceable_code_key;
CREATE UNIQUE INDEX IF NOT EXISTS batch_traceable_code_key ON public.batch (traceable_code)
  WHERE record_status = 'active' AND is_reversal IS NOT TRUE;
ALTER TABLE public.blend_batches DROP CONSTRAINT IF EXISTS blend_batches_blend_code_key;
CREATE UNIQUE INDEX IF NOT EXISTS blend_batches_blend_code_key ON public.blend_batches (blend_code)
  WHERE record_status = 'active' AND is_reversal IS NOT TRUE;
ALTER TABLE public.sku_production DROP CONSTRAINT IF EXISTS sku_production_production_code_key;
CREATE UNIQUE INDEX IF NOT EXISTS sku_production_production_code_key ON public.sku_production (production_code)
  WHERE record_status = 'active' AND is_reversal IS NOT TRUE;
ALTER TABLE public.sku_production DROP CONSTRAINT IF EXISTS sku_production_traceable_code_key;
CREATE UNIQUE INDEX IF NOT EXISTS sku_production_traceable_code_key ON public.sku_production (traceable_code)
  WHERE record_status = 'active' AND is_reversal IS NOT TRUE;
ALTER TABLE public.sku_outbound DROP CONSTRAINT IF EXISTS sku_outbound_outbound_code_key;
CREATE UNIQUE INDEX IF NOT EXISTS sku_outbound_outbound_code_key ON public.sku_outbound (outbound_code)
  WHERE record_status = 'active' AND is_reversal IS NOT TRUE;
