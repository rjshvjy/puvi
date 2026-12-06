-- 004: the single stock record (session 4, 06-12-2026)
--
-- stock_movements is one signed row per receipt or issue of stock, read
-- straight from the entries that cause them, so it can never drift from
-- them. Each row names the lot it touches:
--   material lots   purchase_items.item_id  (lot unknown: NULL lot_id)
--   oil lots        batch.batch_id ('batch') or blend_batches.blend_id ('blend')
--   oil cake lots   batch.batch_id
--   bottle lots     sku_production.production_id
-- Only live entries count (record_status = 'active', not a reversal mirror):
-- a reversed entry and its mirror net to zero, so leaving both out gives the
-- same totals. Transfers between locations move no stock out of a lot and
-- are not listed. Quantities: + into the lot, - out of it.
--
-- stock_lot_balances sums it per lot: what is left of each lot.

CREATE OR REPLACE VIEW public.stock_movements AS
-- Raw material received
SELECT 'material'::text AS item_kind, i.material_id, NULL::text AS oil_type, NULL::integer AS sku_id,
       'purchase_items'::text AS lot_table, i.item_id AS lot_id,
       p.purchase_date AS movement_day, i.quantity::numeric AS quantity, i.landed_cost_per_unit::numeric AS unit_cost,
       'purchase'::text AS movement_type, 'purchases'::text AS source_table, p.purchase_id AS source_id
FROM purchase_items i JOIN purchases p ON p.purchase_id = i.purchase_id
WHERE i.record_status = 'active' AND i.is_reversal IS NOT TRUE
  AND p.record_status = 'active' AND p.is_reversal IS NOT TRUE

UNION ALL -- Opening stock of raw material
SELECT 'material', inv.material_id, NULL, NULL, 'opening', NULL, 0,
       inv.opening_stock, inv.weighted_avg_cost, 'opening', 'inventory', inv.inventory_id
FROM inventory inv WHERE inv.material_id IS NOT NULL AND COALESCE(inv.opening_stock, 0) <> 0

UNION ALL -- Seed issued to a batch (lot = the purchase whose code the batch names)
SELECT 'material', b.seed_material_id, NULL, NULL,
       'purchase_items', (SELECT min(pi.item_id) FROM purchases pp
                            JOIN purchase_items pi ON pi.purchase_id = pp.purchase_id
                           WHERE pp.traceable_code = b.seed_purchase_code
                             AND pp.record_status = 'active' AND pp.is_reversal IS NOT TRUE
                             AND pi.record_status = 'active' AND pi.material_id = b.seed_material_id),
       b.production_date, -b.seed_quantity_before_drying, NULL, 'batch_seed', 'batch', b.batch_id
FROM batch b WHERE b.record_status = 'active' AND b.is_reversal IS NOT TRUE AND b.seed_material_id IS NOT NULL

UNION ALL -- Packing material used by a packing run
SELECT 'material', c.material_id, NULL, NULL, 'purchase_items', NULL,
       sp.production_date, -c.actual_quantity, c.material_cost_per_unit, 'packing_material',
       'sku_production', sp.production_id
FROM sku_material_consumption c JOIN sku_production sp ON sp.production_id = c.production_id
WHERE sp.record_status = 'active' AND sp.is_reversal IS NOT TRUE

UNION ALL -- Raw material written off
SELECT 'material', w.material_id, NULL, NULL, 'purchase_items', NULL,
       w.writeoff_date, -w.quantity, w.weighted_avg_cost, 'writeoff', 'material_writeoffs', w.writeoff_id
FROM material_writeoffs w
WHERE w.material_id IS NOT NULL AND w.record_status = 'active' AND w.is_reversal IS NOT TRUE

UNION ALL -- Bought oil used in a blend (it is a raw material)
SELECT 'material', inv.material_id, NULL, NULL, 'purchase_items', NULL,
       bb.blend_date, -c.quantity_used, c.cost_per_unit, 'blend_component', 'blend_batches', bb.blend_id
FROM blend_batch_components c JOIN blend_batches bb ON bb.blend_id = c.blend_id
JOIN inventory inv ON inv.inventory_id = c.source_inventory_id
WHERE c.source_type = 'outsourced' AND bb.record_status = 'active' AND bb.is_reversal IS NOT TRUE

UNION ALL -- Oil made by a batch
SELECT 'oil', NULL, b.oil_type, NULL, 'batch', b.batch_id,
       b.production_date, b.oil_yield, b.oil_cost_per_kg, 'batch_oil', 'batch', b.batch_id
FROM batch b WHERE b.record_status = 'active' AND b.is_reversal IS NOT TRUE

UNION ALL -- Oil taken into a blend
SELECT 'oil', NULL, c.oil_type, NULL,
       CASE c.source_type WHEN 'extraction' THEN 'batch' ELSE 'blend' END, c.source_batch_id,
       bb.blend_date, -c.quantity_used, c.cost_per_unit, 'blend_component', 'blend_batches', bb.blend_id
FROM blend_batch_components c JOIN blend_batches bb ON bb.blend_id = c.blend_id
WHERE c.source_type IN ('extraction', 'blended') AND bb.record_status = 'active' AND bb.is_reversal IS NOT TRUE

UNION ALL -- Oil made by a blend
SELECT 'oil', NULL, bb.result_oil_type, NULL, 'blend', bb.blend_id,
       bb.blend_date, bb.total_quantity, bb.weighted_avg_cost, 'blend_oil', 'blend_batches', bb.blend_id
FROM blend_batches bb WHERE bb.record_status = 'active' AND bb.is_reversal IS NOT TRUE

UNION ALL -- Oil packed into bottles
SELECT 'oil', NULL, NULL, sp.sku_id, a.source_type, a.source_id,
       sp.production_date, -a.quantity_allocated, a.oil_cost_per_kg, 'packing_oil', 'sku_production', sp.production_id
FROM sku_oil_allocation a JOIN sku_production sp ON sp.production_id = a.production_id
WHERE sp.record_status = 'active' AND sp.is_reversal IS NOT TRUE

UNION ALL -- Oil cake made by a batch
SELECT 'oil_cake', NULL, b.oil_type, NULL, 'batch', b.batch_id,
       b.production_date, b.oil_cake_yield, b.cake_estimated_rate, 'batch_cake', 'batch', b.batch_id
FROM batch b WHERE b.record_status = 'active' AND b.is_reversal IS NOT TRUE AND COALESCE(b.oil_cake_yield, 0) <> 0

UNION ALL -- Oil cake sold
SELECT 'oil_cake', NULL, NULL, NULL, 'batch', a.batch_id,
       s.sale_date, -a.quantity_allocated, a.actual_sale_rate, 'cake_sale', 'oil_cake_sales', s.sale_id
FROM oil_cake_sale_allocations a JOIN oil_cake_sales s ON s.sale_id = a.sale_id
WHERE s.record_status = 'active' AND s.is_reversal IS NOT TRUE AND COALESCE(s.grade, 'oil_cake') = 'oil_cake'  -- grade holds the by-product type

UNION ALL -- Oil cake written off (reference_id is the batch)
SELECT 'oil_cake', NULL, NULL, NULL, 'batch', w.reference_id,
       w.writeoff_date, -w.quantity, w.weighted_avg_cost, 'writeoff', 'material_writeoffs', w.writeoff_id
FROM material_writeoffs w
WHERE w.reference_type = 'oil_cake' AND w.record_status = 'active' AND w.is_reversal IS NOT TRUE

UNION ALL -- Bottles packed
SELECT 'sku', NULL, NULL, sp.sku_id, 'sku_production', sp.production_id,
       sp.production_date, sp.bottles_produced, sp.cost_per_bottle, 'packing', 'sku_production', sp.production_id
FROM sku_production sp WHERE sp.record_status = 'active' AND sp.is_reversal IS NOT TRUE

UNION ALL -- Bottles sold (one row per production lot the sale drew on)
SELECT 'sku', NULL, NULL, it.sku_id, 'sku_production', (al->>'production_id')::integer,
       o.outbound_date, -(al->>'quantity')::numeric, (al->>'production_cost')::numeric,
       'sale', 'sku_outbound', o.outbound_id
FROM sku_outbound o JOIN sku_outbound_items it ON it.outbound_id = o.outbound_id
CROSS JOIN LATERAL jsonb_array_elements(it.allocation_data->'allocations') al
WHERE o.transaction_type = 'sales' AND o.record_status = 'active' AND o.is_reversal IS NOT TRUE
  AND COALESCE(it.status, 'active') = 'active'

UNION ALL -- Bottles written off (reference_id is the sku_inventory row)
SELECT 'sku', NULL, NULL, si.sku_id, 'sku_production', si.production_id,
       w.writeoff_date, -w.quantity, w.weighted_avg_cost, 'writeoff', 'material_writeoffs', w.writeoff_id
FROM material_writeoffs w JOIN sku_inventory si ON si.inventory_id = w.reference_id
WHERE w.reference_type = 'sku' AND w.record_status = 'active' AND w.is_reversal IS NOT TRUE;


CREATE OR REPLACE VIEW public.stock_lot_balances AS
SELECT item_kind, lot_table, lot_id,
       max(material_id) AS material_id, max(oil_type) AS oil_type, max(sku_id) AS sku_id,
       sum(quantity) FILTER (WHERE quantity > 0) AS quantity_in,
       -COALESCE(sum(quantity) FILTER (WHERE quantity < 0), 0) AS quantity_out,
       sum(quantity) AS quantity_left
FROM public.stock_movements
WHERE lot_id IS NOT NULL
GROUP BY item_kind, lot_table, lot_id;

-- Views run with the caller's rights, so RLS on the tables still applies.
ALTER VIEW public.stock_movements SET (security_invoker = true);
ALTER VIEW public.stock_lot_balances SET (security_invoker = true);

-- Where a cost correction landed (a batch, a blend, a packing run)
ALTER TABLE public.cost_corrections
  ADD COLUMN IF NOT EXISTS affected_table varchar(50),
  ADD COLUMN IF NOT EXISTS affected_id integer;
