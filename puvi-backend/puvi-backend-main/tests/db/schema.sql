-- PUVI database schema snapshot for the local test harness.
-- Generated from the live puvi-system database (public schema) on 2026-12-05
-- with tests/db/export_queries.sql. Regenerate after schema changes.
-- Tables, sequences, constraints, indexes, functions, views, triggers.

CREATE SEQUENCE IF NOT EXISTS public.adjustment_seq;
CREATE SEQUENCE IF NOT EXISTS public.batch_batch_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.batch_cost_details_cost_detail_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.batch_extended_costs_cost_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.batch_time_tracking_tracking_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.blend_batch_components_component_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.blend_batches_blend_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.bom_category_mapping_mapping_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.categories_master_category_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.cost_element_activities_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.cost_element_categories_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.cost_element_rate_history_history_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.cost_element_unit_types_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.cost_elements_master_element_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.cost_override_log_log_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.customer_ship_to_locations_ship_to_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.customers_customer_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.edit_delete_rules_rule_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.field_edit_rules_rule_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.inventory_inventory_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.locations_master_location_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.masters_audit_log_audit_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.material_writeoffs_writeoff_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.materials_material_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.oil_cake_inventory_cake_inventory_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.oil_cake_sale_allocations_allocation_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.oil_cake_sales_sale_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.opening_balances_balance_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.package_sizes_master_size_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.production_units_unit_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.products_product_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.purchase_items_item_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.purchase_return_items_return_item_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.purchase_return_seq;
CREATE SEQUENCE IF NOT EXISTS public.purchase_returns_return_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.purchases_purchase_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.recipes_recipe_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.serial_number_tracking_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_bom_details_detail_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_bom_master_bom_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_cost_overrides_override_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_expiry_tracking_tracking_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_inventory_inventory_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_master_sku_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_material_consumption_consumption_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_mrp_history_mrp_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_oil_allocation_allocation_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_outbound_items_item_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_outbound_outbound_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.sku_production_production_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.subcategories_master_subcategory_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.suppliers_supplier_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.system_configuration_config_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.tags_tag_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.transaction_adjustments_adjustment_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.transaction_audit_log_audit_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.uom_master_uom_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.writeoff_impact_tracking_tracking_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.writeoff_monthly_summary_summary_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.year_end_closing_closing_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.yield_ranges_yield_id_seq;

-- ====SECTION====
CREATE TABLE public.batch (batch_id integer DEFAULT nextval('batch_batch_id_seq'::regclass) NOT NULL, batch_code character varying(50) NOT NULL, recipe_id integer, oil_type character varying(50) NOT NULL, seed_quantity_before_drying numeric(10,2), seed_quantity_after_drying numeric(10,2), drying_loss numeric(10,2), oil_yield numeric(10,2), oil_yield_percent numeric(5,2), oil_cake_yield numeric(10,2), oil_cake_yield_percent numeric(5,2), production_date integer, sludge_yield numeric(10,2), sludge_yield_percent numeric(5,2), labor_hours numeric(10,2), labor_cost numeric(10,2), electricity_units numeric(10,2), electricity_cost numeric(10,2), total_overhead_cost numeric(10,2), total_production_cost numeric(10,2), net_oil_cost numeric(10,2), oil_cost_per_kg numeric(10,2), cake_estimated_rate numeric(10,2), cake_actual_rate numeric(10,2), sludge_estimated_rate numeric(10,2), sludge_actual_rate numeric(10,2), cake_sold_quantity numeric(10,2) DEFAULT 0, sludge_sold_quantity numeric(10,2) DEFAULT 0, traceable_code character varying(50), seed_purchase_code character varying(50), seed_material_id integer, status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone, boundary_crossed boolean DEFAULT false, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.batch_cost_details (cost_detail_id integer DEFAULT nextval('batch_cost_details_cost_detail_id_seq'::regclass) NOT NULL, batch_id integer NOT NULL, cost_element character varying(100) NOT NULL, master_rate numeric(10,2), override_rate numeric(10,2), quantity numeric(10,2), total_cost numeric(10,2), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.batch_cost_details_backup (cost_detail_id integer, batch_id integer, cost_element character varying(100), master_rate numeric(10,2), override_rate numeric(10,2), quantity numeric(10,2), total_cost numeric(10,2), created_at timestamp without time zone);

CREATE TABLE public.batch_extended_costs (cost_id integer DEFAULT nextval('batch_extended_costs_cost_id_seq'::regclass) NOT NULL, batch_id integer, element_id integer, element_name character varying(100), quantity_or_hours numeric(10,2), rate_used numeric(10,2), total_cost numeric(10,2), is_applied boolean DEFAULT true, override_reason text, created_by character varying(100), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone);

CREATE TABLE public.batch_time_tracking (tracking_id integer DEFAULT nextval('batch_time_tracking_tracking_id_seq'::regclass) NOT NULL, batch_id integer, process_type character varying(50), start_datetime timestamp without time zone NOT NULL, end_datetime timestamp without time zone, total_hours numeric(5,2), rounded_hours integer, operator_name character varying(100), notes text, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.blend_batch_components (component_id integer DEFAULT nextval('blend_batch_components_component_id_seq'::regclass) NOT NULL, blend_id integer, oil_type character varying(50) NOT NULL, source_type character varying(20) NOT NULL, source_batch_id integer, source_batch_code character varying(100), source_inventory_id integer, quantity_used numeric(10,2) NOT NULL, percentage numeric(5,2) NOT NULL, cost_per_unit numeric(10,2) NOT NULL, traceable_code character varying(100), status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.blend_batches (blend_id integer DEFAULT nextval('blend_batches_blend_id_seq'::regclass) NOT NULL, blend_code character varying(100) NOT NULL, blend_description character varying(100), blend_date integer NOT NULL, total_quantity numeric(10,2) NOT NULL, weighted_avg_cost numeric(10,2) NOT NULL, traceable_code character varying(100), created_by character varying(100), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, result_oil_type character varying(50), status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone, boundary_crossed boolean DEFAULT false);

CREATE TABLE public.bom_category_mapping (mapping_id integer DEFAULT nextval('bom_category_mapping_mapping_id_seq'::regclass) NOT NULL, bom_category character varying(50) NOT NULL, material_categories text[], keywords text[], display_order integer DEFAULT 0, is_active boolean DEFAULT true, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.categories_master (category_id integer DEFAULT nextval('categories_master_category_id_seq'::regclass) NOT NULL, category_name character varying(50) NOT NULL, requires_subcategory boolean DEFAULT false, is_active boolean DEFAULT true, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.cost_element_activities (id integer DEFAULT nextval('cost_element_activities_id_seq'::regclass) NOT NULL, activity_name character varying(50) NOT NULL, description text, display_order integer DEFAULT 0, is_active boolean DEFAULT true);

CREATE TABLE public.cost_element_categories (id integer DEFAULT nextval('cost_element_categories_id_seq'::regclass) NOT NULL, category_name character varying(50) NOT NULL, description text, display_order integer DEFAULT 0, is_active boolean DEFAULT true);

CREATE TABLE public.cost_element_rate_history (history_id integer DEFAULT nextval('cost_element_rate_history_history_id_seq'::regclass) NOT NULL, element_id integer, old_rate numeric(10,2), new_rate numeric(10,2), effective_from date, effective_to date, changed_by character varying(100), change_reason text, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.cost_element_unit_types (id integer DEFAULT nextval('cost_element_unit_types_id_seq'::regclass) NOT NULL, unit_type character varying(50) NOT NULL, description text, display_order integer DEFAULT 0, is_active boolean DEFAULT true);

CREATE TABLE public.cost_elements_backup (element_id integer, element_name character varying(255), category character varying(50), unit_type character varying(50), default_rate numeric(10,2), gst_rate numeric(5,2), calculation_method character varying(50));

CREATE TABLE public.cost_elements_master (element_id integer DEFAULT nextval('cost_elements_master_element_id_seq'::regclass) NOT NULL, element_name character varying(100) NOT NULL, category character varying(50), unit_type character varying(50), default_rate numeric(10,2) NOT NULL, calculation_method character varying(50), is_optional boolean DEFAULT false, applicable_to character varying(50), display_order integer, is_active boolean DEFAULT true, notes text, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, created_by character varying(100), activity character varying(50), module_specific character varying(100), package_size_id integer);

CREATE TABLE public.cost_override_log (log_id integer DEFAULT nextval('cost_override_log_log_id_seq'::regclass) NOT NULL, module_name character varying(50), record_id integer, element_id integer, element_name character varying(100), original_rate numeric(10,2), override_rate numeric(10,2), reason text, overridden_by character varying(100), override_datetime timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.customer_ship_to_locations (ship_to_id integer DEFAULT nextval('customer_ship_to_locations_ship_to_id_seq'::regclass) NOT NULL, customer_id integer NOT NULL, location_code character varying(20) NOT NULL, location_name character varying(255) NOT NULL, address_line1 character varying(255), address_line2 character varying(255), city character varying(100), state character varying(50), pincode character varying(10), contact_person character varying(100), contact_phone character varying(15), gst_number character varying(15), is_default boolean DEFAULT false, is_active boolean DEFAULT true, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, created_by character varying(100));

CREATE TABLE public.customers (customer_id integer DEFAULT nextval('customers_customer_id_seq'::regclass) NOT NULL, customer_code character varying(10) NOT NULL, customer_name character varying(255) NOT NULL, customer_type character varying(50), gst_number character varying(15), pan_number character varying(10), contact_person character varying(100), contact_phone character varying(15), contact_email character varying(100), is_active boolean DEFAULT true, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, created_by character varying(100));

CREATE TABLE public.edit_delete_rules (rule_id integer DEFAULT nextval('edit_delete_rules_rule_id_seq'::regclass) NOT NULL, table_name character varying(50) NOT NULL, field_name character varying(50), is_safe_field boolean DEFAULT false, is_immutable boolean DEFAULT false, affects_downstream boolean DEFAULT false, notes text, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.field_edit_rules (rule_id integer DEFAULT nextval('field_edit_rules_rule_id_seq'::regclass) NOT NULL, table_name character varying(100) NOT NULL, field_name character varying(100) NOT NULL, classification character varying(20) NOT NULL, dependency_check_sql text, edit_condition text, reason_template text, affects_calculation boolean DEFAULT false, affects_inventory boolean DEFAULT false, affects_traceability boolean DEFAULT false, display_order integer DEFAULT 0, is_active boolean DEFAULT true);

CREATE TABLE public.inventory (inventory_id integer DEFAULT nextval('inventory_inventory_id_seq'::regclass) NOT NULL, material_id integer, product_id integer, opening_stock numeric(10,2) DEFAULT 0, purchases numeric(10,2) DEFAULT 0, consumption numeric(10,2) DEFAULT 0, closing_stock numeric(10,2) DEFAULT 0, weighted_avg_cost numeric(10,2) DEFAULT 0, last_updated integer, oil_type character varying(50), is_bulk_oil boolean DEFAULT false, source_type character varying(50), source_reference_id integer);

CREATE TABLE public.locations_master (location_id integer DEFAULT nextval('locations_master_location_id_seq'::regclass) NOT NULL, location_code character varying(10) NOT NULL, location_name character varying(255) NOT NULL, location_type character varying(20) NOT NULL, ownership character varying(20) NOT NULL, customer_id integer, address_line1 character varying(255), address_line2 character varying(255), city character varying(100), state character varying(50), pincode character varying(10), is_production_unit boolean DEFAULT false, is_sales_point boolean DEFAULT false, is_default boolean DEFAULT false, is_active boolean DEFAULT true, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, created_by character varying(100), notes text, contact_person character varying(100), contact_phone character varying(20), contact_email character varying(100), gst_number character varying(15));

CREATE TABLE public.masters_audit_log (audit_id integer DEFAULT nextval('masters_audit_log_audit_id_seq'::regclass) NOT NULL, table_name character varying(50) NOT NULL, record_id integer NOT NULL, action character varying(20) NOT NULL, old_values jsonb, new_values jsonb, changed_fields text[], changed_by character varying(100), changed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, ip_address character varying(45), user_agent text, reason text, session_id character varying(100));

CREATE TABLE public.material_tags (material_id integer NOT NULL, tag_id integer NOT NULL);

CREATE TABLE public.material_writeoffs (writeoff_id integer DEFAULT nextval('material_writeoffs_writeoff_id_seq'::regclass) NOT NULL, material_id integer, writeoff_date integer NOT NULL, quantity numeric(10,2) NOT NULL, weighted_avg_cost numeric(10,2) NOT NULL, total_cost numeric(10,2) NOT NULL, scrap_value numeric(10,2) DEFAULT 0, net_loss numeric(10,2) NOT NULL, reason_code character varying(50), reason_description text, reference_type character varying(50), reference_id integer, notes text, created_by character varying(255), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone, boundary_crossed boolean DEFAULT false, reversal_status character varying(20), reversed_by integer, reversal_of integer, adjustment_type character varying(50));

CREATE TABLE public.materials (material_id integer DEFAULT nextval('materials_material_id_seq'::regclass) NOT NULL, material_name character varying(255) NOT NULL, category character varying(50), unit character varying(50) NOT NULL, current_cost numeric(10,2) NOT NULL, gst_rate numeric(5,2) DEFAULT 5.00, density numeric(5,2) DEFAULT 0.91, last_updated integer NOT NULL, notes text, supplier_id integer, short_code character varying(6), material_type character varying(20), is_active boolean DEFAULT true, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, subcategory_id integer, produces_oil_type character varying(50));

CREATE TABLE public.oil_cake_inventory (cake_inventory_id integer DEFAULT nextval('oil_cake_inventory_cake_inventory_id_seq'::regclass) NOT NULL, batch_id integer, oil_type character varying(50), quantity_produced numeric(10,2), quantity_remaining numeric(10,2), estimated_rate numeric(10,2), production_date integer, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone);

CREATE TABLE public.oil_cake_sale_allocations (allocation_id integer DEFAULT nextval('oil_cake_sale_allocations_allocation_id_seq'::regclass) NOT NULL, sale_id integer, batch_id integer, quantity_allocated numeric(10,2), original_estimate_rate numeric(10,2), actual_sale_rate numeric(10,2), cost_adjustment_per_kg numeric(10,2), oil_cost_adjustment numeric(10,2), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, status character varying(20) DEFAULT 'active'::character varying);

CREATE TABLE public.oil_cake_sales (sale_id integer DEFAULT nextval('oil_cake_sales_sale_id_seq'::regclass) NOT NULL, sale_date integer NOT NULL, invoice_number character varying(100), buyer_name character varying(255), oil_type character varying(50), grade character varying(20), quantity_sold numeric(10,2), sale_rate numeric(10,2), total_amount numeric(10,2), transport_cost numeric(10,2) DEFAULT 0, net_rate numeric(10,2), notes text, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, packing_cost numeric(10,2) DEFAULT 0, status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone, boundary_crossed boolean DEFAULT false);

CREATE TABLE public.opening_balances (balance_id integer DEFAULT nextval('opening_balances_balance_id_seq'::regclass) NOT NULL, material_id integer, balance_date integer NOT NULL, quantity numeric(10,2) DEFAULT 0 NOT NULL, rate_per_unit numeric(10,2) DEFAULT 0 NOT NULL, total_value numeric(12,2) GENERATED ALWAYS AS ((quantity * rate_per_unit)) STORED, entry_type character varying(20) DEFAULT 'initial'::character varying, financial_year character varying(7), notes text, entered_by character varying(100), entered_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, is_processed boolean DEFAULT false, processed_at timestamp without time zone);

CREATE TABLE public.package_sizes_master (size_id integer DEFAULT nextval('package_sizes_master_size_id_seq'::regclass) NOT NULL, size_code character varying(20) NOT NULL, size_name character varying(50) NOT NULL, size_in_ml integer NOT NULL, size_in_liters numeric(5,3) NOT NULL, display_order integer DEFAULT 0, is_active boolean DEFAULT true, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, created_by character varying(100));

CREATE TABLE public.production_units (unit_id integer DEFAULT nextval('production_units_unit_id_seq'::regclass) NOT NULL, unit_name character varying(100) NOT NULL, short_code character varying(3) NOT NULL, location character varying(255), is_own_unit boolean DEFAULT false, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.products (product_id integer DEFAULT nextval('products_product_id_seq'::regclass) NOT NULL, product_name character varying(255) NOT NULL, oil_type character varying(50), package_size character varying(50), density numeric(5,2) DEFAULT 0.91, weight numeric(10,2));

CREATE TABLE public.purchase_items (item_id integer DEFAULT nextval('purchase_items_item_id_seq'::regclass) NOT NULL, purchase_id integer, material_id integer, quantity numeric(10,2) NOT NULL, rate numeric(10,2) NOT NULL, amount numeric(10,2) NOT NULL, gst_rate numeric(5,2) NOT NULL, gst_amount numeric(10,2) NOT NULL, transport_charges numeric(10,2) DEFAULT 0, handling_charges numeric(10,2) DEFAULT 0, total_amount numeric(10,2) NOT NULL, landed_cost_per_unit numeric(10,2) NOT NULL, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone);

CREATE TABLE public.purchase_return_items (return_item_id integer DEFAULT nextval('purchase_return_items_return_item_id_seq'::regclass) NOT NULL, return_id integer, original_item_id integer, material_id integer, quantity_returned numeric(10,2) NOT NULL, rate numeric(10,2) NOT NULL, amount numeric(12,2) NOT NULL, gst_amount numeric(10,2), reason text, batch_affected character varying(50), landed_cost_reversed numeric(10,2));

CREATE TABLE public.purchase_returns (return_id integer DEFAULT nextval('purchase_returns_return_id_seq'::regclass) NOT NULL, return_code character varying(50) NOT NULL, original_purchase_id integer, supplier_id integer, return_date integer NOT NULL, return_type character varying(50), debit_note_number character varying(50), debit_note_date integer, total_return_value numeric(12,2), gst_reversed numeric(10,2), transport_deduction numeric(10,2), status character varying(20) DEFAULT 'draft'::character varying, approval_status character varying(20) DEFAULT 'pending'::character varying, approved_by character varying(100), approved_at timestamp without time zone, notes text, created_by character varying(100), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.purchases (purchase_id integer DEFAULT nextval('purchases_purchase_id_seq'::regclass) NOT NULL, material_id integer, quantity numeric(10,2), cost_per_unit numeric(10,2), gst_rate numeric(5,2), invoice_ref character varying(50), purchase_date integer, supplier_name character varying(255), batch_number character varying(100), transport_cost numeric(10,2) DEFAULT 0, loading_charges numeric(10,2) DEFAULT 0, total_cost numeric(10,2), landed_cost_per_unit numeric(10,2), supplier_id integer, subtotal numeric(10,2), total_gst_amount numeric(10,2), edited_by character varying(255), edited_at timestamp without time zone, status character varying(20) DEFAULT 'active'::character varying, traceable_code character varying(50), boundary_crossed boolean DEFAULT false, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, reversal_status character varying(20), reversed_by integer, reversal_of integer, replaces integer, is_reversal boolean DEFAULT false);

CREATE TABLE public.purchases_backup (purchase_id integer, material_id integer, quantity numeric(10,2), cost_per_unit numeric(10,2), gst_rate numeric(5,2), invoice_ref character varying(50), purchase_date integer, supplier_name character varying(255), batch_number character varying(100), transport_cost numeric(10,2), loading_charges numeric(10,2), total_cost numeric(10,2), landed_cost_per_unit numeric(10,2));

CREATE TABLE public.recipes (recipe_id integer DEFAULT nextval('recipes_recipe_id_seq'::regclass) NOT NULL, recipe_name character varying(255) NOT NULL, type character varying(50), oil_type character varying(50), material_id integer, quantity numeric(10,2), expected_yield numeric(5,4));

CREATE TABLE public.seed_batch_tracking (seed_purchase_code character varying(100) NOT NULL, material_id integer, last_batch_serial integer DEFAULT 0, last_updated timestamp without time zone DEFAULT CURRENT_TIMESTAMP, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.serial_number_tracking (id integer DEFAULT nextval('serial_number_tracking_id_seq'::regclass) NOT NULL, material_id integer, supplier_id integer, financial_year character varying(7), current_serial integer DEFAULT 0, last_updated timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.sku_bom_details (detail_id integer DEFAULT nextval('sku_bom_details_detail_id_seq'::regclass) NOT NULL, bom_id integer NOT NULL, material_id integer NOT NULL, material_category character varying(50) NOT NULL, quantity_per_unit numeric(10,4) DEFAULT 1 NOT NULL, is_shared boolean DEFAULT false, applicable_sizes text[], notes text);

CREATE TABLE public.sku_bom_master (bom_id integer DEFAULT nextval('sku_bom_master_bom_id_seq'::regclass) NOT NULL, sku_id integer NOT NULL, version_number integer NOT NULL, effective_from integer NOT NULL, effective_to integer, is_current boolean DEFAULT true, notes text, created_by character varying(100), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.sku_cost_overrides (override_id integer DEFAULT nextval('sku_cost_overrides_override_id_seq'::regclass) NOT NULL, production_id integer NOT NULL, element_id integer, element_name character varying(100) NOT NULL, original_rate numeric(10,2) NOT NULL, override_rate numeric(10,2) NOT NULL, quantity numeric(10,2) NOT NULL, reason text NOT NULL, approved_by character varying(100), created_by character varying(100), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.sku_expiry_tracking (tracking_id integer DEFAULT nextval('sku_expiry_tracking_tracking_id_seq'::regclass) NOT NULL, production_id integer NOT NULL, sku_id integer NOT NULL, production_date integer NOT NULL, expiry_date integer NOT NULL, quantity_produced numeric(10,2) NOT NULL, quantity_remaining numeric(10,2) NOT NULL, status character varying(50) DEFAULT 'active'::character varying, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, location_id integer);

CREATE TABLE public.sku_inventory (inventory_id integer DEFAULT nextval('sku_inventory_inventory_id_seq'::regclass) NOT NULL, sku_id integer, production_id integer, quantity_available numeric(10,2) DEFAULT 0 NOT NULL, expiry_date integer, mrp numeric(10,2), location character varying(100), batch_code character varying(50), status character varying(20) DEFAULT 'active'::character varying, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, location_id integer, quantity_allocated numeric(10,2) DEFAULT 0, last_updated timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.sku_master (sku_id integer DEFAULT nextval('sku_master_sku_id_seq'::regclass) NOT NULL, sku_code character varying(50) NOT NULL, product_name character varying(100) NOT NULL, oil_type character varying(50) NOT NULL, package_size character varying(20) NOT NULL, bottle_type character varying(50) DEFAULT 'PET'::character varying, density numeric(5,3) DEFAULT 0.91 NOT NULL, is_active boolean DEFAULT true, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, created_by character varying(100), mrp_current numeric(10,2), shelf_life_months integer, mrp_effective_date integer, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, packaged_weight_kg numeric(10,4));

CREATE TABLE public.sku_material_consumption (consumption_id integer DEFAULT nextval('sku_material_consumption_consumption_id_seq'::regclass) NOT NULL, production_id integer NOT NULL, material_id integer NOT NULL, planned_quantity numeric(10,4) NOT NULL, actual_quantity numeric(10,4) NOT NULL, variance_quantity numeric(10,4), material_cost_per_unit numeric(10,2) NOT NULL, total_cost numeric(10,2) NOT NULL, notes text, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, status character varying(20) DEFAULT 'active'::character varying);

CREATE TABLE public.sku_mrp_history (mrp_id integer DEFAULT nextval('sku_mrp_history_mrp_id_seq'::regclass) NOT NULL, sku_id integer NOT NULL, mrp_amount numeric(10,2) NOT NULL, effective_from integer NOT NULL, effective_to integer, changed_by character varying(100), change_reason text, is_current boolean DEFAULT false, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.sku_oil_allocation (allocation_id integer DEFAULT nextval('sku_oil_allocation_allocation_id_seq'::regclass) NOT NULL, production_id integer NOT NULL, source_type character varying(20) NOT NULL, source_id integer NOT NULL, source_traceable_code character varying(50) NOT NULL, quantity_allocated numeric(10,2) NOT NULL, oil_cost_per_kg numeric(10,2) NOT NULL, allocation_cost numeric(10,2) NOT NULL, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, status character varying(20) DEFAULT 'active'::character varying);

CREATE TABLE public.sku_outbound (outbound_id integer DEFAULT nextval('sku_outbound_outbound_id_seq'::regclass) NOT NULL, outbound_code character varying(50) NOT NULL, transaction_type character varying(20) NOT NULL, from_location_id integer NOT NULL, to_location_id integer, customer_id integer, customer_po_number character varying(50), invoice_number character varying(50), eway_bill_number character varying(20), outbound_date integer NOT NULL, dispatch_date integer, transport_mode character varying(20), transport_vendor character varying(255), vehicle_number character varying(20), lr_number character varying(50), transport_cost numeric(10,2) DEFAULT 0, status character varying(20) DEFAULT 'draft'::character varying, notes text, created_by character varying(100), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, ship_to_location_id integer, handling_cost numeric(10,2) DEFAULT 0, total_shipment_weight_kg numeric(10,2), stn_number character varying(50), stn_date integer, shipment_id character varying(50), subtotal numeric(12,2), total_gst_amount numeric(10,2), grand_total numeric(12,2), edited_by character varying(255), edited_at timestamp without time zone, boundary_crossed boolean DEFAULT false);

CREATE TABLE public.sku_outbound_items (item_id integer DEFAULT nextval('sku_outbound_items_item_id_seq'::regclass) NOT NULL, outbound_id integer, sku_id integer NOT NULL, quantity_ordered integer NOT NULL, quantity_shipped integer, allocation_data jsonb NOT NULL, unit_price numeric(10,2), line_total numeric(12,2), notes text, item_weight_kg numeric(10,3), transport_cost_per_unit numeric(10,2), transport_cost_per_kg numeric(10,4), handling_cost_per_unit numeric(10,2), handling_cost_per_kg numeric(10,4), gst_rate numeric(5,2), base_price numeric(10,2), gst_amount numeric(10,2), status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.sku_production (production_id integer DEFAULT nextval('sku_production_production_id_seq'::regclass) NOT NULL, production_code character varying(50) NOT NULL, traceable_code character varying(10) NOT NULL, sku_id integer NOT NULL, bom_id integer NOT NULL, production_date integer NOT NULL, packing_date integer NOT NULL, total_oil_quantity numeric(10,2) NOT NULL, weighted_oil_cost numeric(10,2) NOT NULL, bottles_planned integer NOT NULL, bottles_produced integer NOT NULL, bottles_rejected integer DEFAULT 0, oil_cost_total numeric(10,2), material_cost_total numeric(10,2), labor_cost_total numeric(10,2), overhead_cost_total numeric(10,2) DEFAULT 0, total_production_cost numeric(10,2) NOT NULL, cost_per_bottle numeric(10,2) NOT NULL, production_status character varying(20) DEFAULT 'completed'::character varying, operator_name character varying(100), shift_number integer, production_line character varying(20), quality_check_by character varying(100), notes text, created_by character varying(100), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, expiry_date integer, mrp_at_production numeric(10,2), status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone, boundary_crossed boolean DEFAULT false);

CREATE TABLE public.subcategories_master (subcategory_id integer DEFAULT nextval('subcategories_master_subcategory_id_seq'::regclass) NOT NULL, category_id integer, subcategory_name character varying(100) NOT NULL, subcategory_code character varying(20) NOT NULL, oil_type character varying(50), is_active boolean DEFAULT true, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, gst_rate numeric(5,2));

CREATE TABLE public.suppliers (supplier_id integer DEFAULT nextval('suppliers_supplier_id_seq'::regclass) NOT NULL, supplier_name character varying(255) NOT NULL, contact_person character varying(255), phone character varying(50), email character varying(255), address text, gst_number character varying(50), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, short_code character varying(3), is_active boolean DEFAULT true);

CREATE TABLE public.system_configuration (config_id integer DEFAULT nextval('system_configuration_config_id_seq'::regclass) NOT NULL, config_key character varying(50) NOT NULL, config_value text, config_type character varying(20), description text, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_by character varying(100));

CREATE TABLE public.tags (tag_id integer DEFAULT nextval('tags_tag_id_seq'::regclass) NOT NULL, tag_name character varying(100) NOT NULL, tag_category character varying(50), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, is_active boolean DEFAULT true);

CREATE TABLE public.transaction_adjustments (adjustment_id integer DEFAULT nextval('transaction_adjustments_adjustment_id_seq'::regclass) NOT NULL, adjustment_code character varying(50) NOT NULL, transaction_type character varying(50) NOT NULL, original_transaction_id integer NOT NULL, adjustment_type character varying(50), adjustment_date integer NOT NULL, impact_description text, financial_impact numeric(12,2), inventory_impact jsonb, cannot_reverse_reason text, approved_by character varying(100), approval_date timestamp without time zone, status character varying(20) DEFAULT 'pending'::character varying, notes text, created_by character varying(100), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.transaction_audit_log (audit_id integer DEFAULT nextval('transaction_audit_log_audit_id_seq'::regclass) NOT NULL, table_name character varying(50) NOT NULL, record_id integer NOT NULL, action character varying(20) NOT NULL, module character varying(50), changed_by character varying(255), old_values jsonb, new_values jsonb, changed_fields text[], reason text, changed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, ip_address character varying(45), user_agent text, session_id character varying(100));

CREATE TABLE public.uom_master (uom_id integer DEFAULT nextval('uom_master_uom_id_seq'::regclass) NOT NULL, uom_code character varying(10) NOT NULL, uom_name character varying(50) NOT NULL, uom_symbol character varying(10) NOT NULL, uom_category character varying(20) NOT NULL, display_order integer DEFAULT 999, is_active boolean DEFAULT true, is_system boolean DEFAULT false, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.writeoff_impact_tracking (tracking_id integer DEFAULT nextval('writeoff_impact_tracking_tracking_id_seq'::regclass) NOT NULL, calculation_date integer NOT NULL, total_writeoffs_value numeric(12,2) DEFAULT 0, total_oil_produced_kg numeric(12,2) DEFAULT 0, impact_per_kg numeric(10,4) DEFAULT 0, writeoff_percentage numeric(5,2) DEFAULT 0, material_writeoffs numeric(12,2) DEFAULT 0, oilcake_writeoffs numeric(12,2) DEFAULT 0, sludge_writeoffs numeric(12,2) DEFAULT 0, sku_writeoffs numeric(12,2) DEFAULT 0, damage_writeoffs numeric(12,2) DEFAULT 0, expiry_writeoffs numeric(12,2) DEFAULT 0, quality_writeoffs numeric(12,2) DEFAULT 0, process_loss_writeoffs numeric(12,2) DEFAULT 0, other_writeoffs numeric(12,2) DEFAULT 0, created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, notes text, status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone);

CREATE TABLE public.writeoff_monthly_summary (summary_id integer DEFAULT nextval('writeoff_monthly_summary_summary_id_seq'::regclass) NOT NULL, month_year integer NOT NULL, month_writeoffs numeric(12,2) DEFAULT 0, month_oil_production numeric(12,2) DEFAULT 0, month_writeoff_count integer DEFAULT 0, month_impact_per_kg numeric(10,4) DEFAULT 0, cumulative_writeoffs numeric(12,2) DEFAULT 0, cumulative_production numeric(12,2) DEFAULT 0, cumulative_impact_per_kg numeric(10,4) DEFAULT 0, month_material_writeoffs numeric(12,2) DEFAULT 0, month_oilcake_writeoffs numeric(12,2) DEFAULT 0, month_sludge_writeoffs numeric(12,2) DEFAULT 0, top_writeoff_reason character varying(50), top_reason_count integer, top_reason_value numeric(12,2), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, status character varying(20) DEFAULT 'active'::character varying, edited_by character varying(255), edited_at timestamp without time zone);

CREATE TABLE public.writeoff_reasons (reason_code character varying(50) NOT NULL, reason_description character varying(255), category character varying(50), is_active boolean DEFAULT true, created_by character varying(100), created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE public.year_end_closing (closing_id integer DEFAULT nextval('year_end_closing_closing_id_seq'::regclass) NOT NULL, financial_year character varying(7) NOT NULL, closing_date integer NOT NULL, material_id integer, material_name character varying(255), category character varying(50), unit character varying(50), closing_quantity numeric(10,2), weighted_avg_cost numeric(10,2), closing_value numeric(12,2), carried_forward boolean DEFAULT false, new_year_opening_id integer, closed_by character varying(100), closed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP, reopened_by character varying(100), reopened_at timestamp without time zone, status character varying(20) DEFAULT 'closed'::character varying, notes text);

CREATE TABLE public.yield_ranges (yield_id integer DEFAULT nextval('yield_ranges_yield_id_seq'::regclass) NOT NULL, oil_type character varying(50), product_type character varying(20), min_yield_percent numeric(5,2), max_yield_percent numeric(5,2), avg_yield_percent numeric(5,2), active boolean DEFAULT true);

-- ====SECTION====
ALTER SEQUENCE public.customers_customer_id_seq OWNED BY public.customers.customer_id;
ALTER SEQUENCE public.transaction_audit_log_audit_id_seq OWNED BY public.transaction_audit_log.audit_id;
ALTER SEQUENCE public.locations_master_location_id_seq OWNED BY public.locations_master.location_id;
ALTER SEQUENCE public.sku_oil_allocation_allocation_id_seq OWNED BY public.sku_oil_allocation.allocation_id;
ALTER SEQUENCE public.sku_material_consumption_consumption_id_seq OWNED BY public.sku_material_consumption.consumption_id;
ALTER SEQUENCE public.sku_cost_overrides_override_id_seq OWNED BY public.sku_cost_overrides.override_id;
ALTER SEQUENCE public.edit_delete_rules_rule_id_seq OWNED BY public.edit_delete_rules.rule_id;
ALTER SEQUENCE public.customer_ship_to_locations_ship_to_id_seq OWNED BY public.customer_ship_to_locations.ship_to_id;
ALTER SEQUENCE public.uom_master_uom_id_seq OWNED BY public.uom_master.uom_id;
ALTER SEQUENCE public.production_units_unit_id_seq OWNED BY public.production_units.unit_id;
ALTER SEQUENCE public.serial_number_tracking_id_seq OWNED BY public.serial_number_tracking.id;
ALTER SEQUENCE public.blend_batches_blend_id_seq OWNED BY public.blend_batches.blend_id;
ALTER SEQUENCE public.blend_batch_components_component_id_seq OWNED BY public.blend_batch_components.component_id;
ALTER SEQUENCE public.sku_outbound_outbound_id_seq OWNED BY public.sku_outbound.outbound_id;
ALTER SEQUENCE public.package_sizes_master_size_id_seq OWNED BY public.package_sizes_master.size_id;
ALTER SEQUENCE public.sku_inventory_inventory_id_seq OWNED BY public.sku_inventory.inventory_id;
ALTER SEQUENCE public.sku_mrp_history_mrp_id_seq OWNED BY public.sku_mrp_history.mrp_id;
ALTER SEQUENCE public.sku_expiry_tracking_tracking_id_seq OWNED BY public.sku_expiry_tracking.tracking_id;
ALTER SEQUENCE public.sku_outbound_items_item_id_seq OWNED BY public.sku_outbound_items.item_id;
ALTER SEQUENCE public.field_edit_rules_rule_id_seq OWNED BY public.field_edit_rules.rule_id;
ALTER SEQUENCE public.cost_element_activities_id_seq OWNED BY public.cost_element_activities.id;
ALTER SEQUENCE public.cost_element_categories_id_seq OWNED BY public.cost_element_categories.id;
ALTER SEQUENCE public.cost_element_unit_types_id_seq OWNED BY public.cost_element_unit_types.id;
ALTER SEQUENCE public.writeoff_impact_tracking_tracking_id_seq OWNED BY public.writeoff_impact_tracking.tracking_id;
ALTER SEQUENCE public.batch_batch_id_seq OWNED BY public.batch.batch_id;
ALTER SEQUENCE public.materials_material_id_seq OWNED BY public.materials.material_id;
ALTER SEQUENCE public.sku_master_sku_id_seq OWNED BY public.sku_master.sku_id;
ALTER SEQUENCE public.sku_bom_master_bom_id_seq OWNED BY public.sku_bom_master.bom_id;
ALTER SEQUENCE public.products_product_id_seq OWNED BY public.products.product_id;
ALTER SEQUENCE public.recipes_recipe_id_seq OWNED BY public.recipes.recipe_id;
ALTER SEQUENCE public.purchases_purchase_id_seq OWNED BY public.purchases.purchase_id;
ALTER SEQUENCE public.cost_elements_master_element_id_seq OWNED BY public.cost_elements_master.element_id;
ALTER SEQUENCE public.inventory_inventory_id_seq OWNED BY public.inventory.inventory_id;
ALTER SEQUENCE public.batch_time_tracking_tracking_id_seq OWNED BY public.batch_time_tracking.tracking_id;
ALTER SEQUENCE public.batch_extended_costs_cost_id_seq OWNED BY public.batch_extended_costs.cost_id;
ALTER SEQUENCE public.cost_override_log_log_id_seq OWNED BY public.cost_override_log.log_id;
ALTER SEQUENCE public.sku_bom_details_detail_id_seq OWNED BY public.sku_bom_details.detail_id;
ALTER SEQUENCE public.suppliers_supplier_id_seq OWNED BY public.suppliers.supplier_id;
ALTER SEQUENCE public.cost_element_rate_history_history_id_seq OWNED BY public.cost_element_rate_history.history_id;
ALTER SEQUENCE public.oil_cake_inventory_cake_inventory_id_seq OWNED BY public.oil_cake_inventory.cake_inventory_id;
ALTER SEQUENCE public.oil_cake_sales_sale_id_seq OWNED BY public.oil_cake_sales.sale_id;
ALTER SEQUENCE public.oil_cake_sale_allocations_allocation_id_seq OWNED BY public.oil_cake_sale_allocations.allocation_id;
ALTER SEQUENCE public.yield_ranges_yield_id_seq OWNED BY public.yield_ranges.yield_id;
ALTER SEQUENCE public.writeoff_monthly_summary_summary_id_seq OWNED BY public.writeoff_monthly_summary.summary_id;
ALTER SEQUENCE public.material_writeoffs_writeoff_id_seq OWNED BY public.material_writeoffs.writeoff_id;
ALTER SEQUENCE public.tags_tag_id_seq OWNED BY public.tags.tag_id;
ALTER SEQUENCE public.purchase_items_item_id_seq OWNED BY public.purchase_items.item_id;
ALTER SEQUENCE public.system_configuration_config_id_seq OWNED BY public.system_configuration.config_id;
ALTER SEQUENCE public.opening_balances_balance_id_seq OWNED BY public.opening_balances.balance_id;
ALTER SEQUENCE public.masters_audit_log_audit_id_seq OWNED BY public.masters_audit_log.audit_id;
ALTER SEQUENCE public.year_end_closing_closing_id_seq OWNED BY public.year_end_closing.closing_id;
ALTER SEQUENCE public.sku_production_production_id_seq OWNED BY public.sku_production.production_id;
ALTER SEQUENCE public.batch_cost_details_cost_detail_id_seq OWNED BY public.batch_cost_details.cost_detail_id;
ALTER SEQUENCE public.categories_master_category_id_seq OWNED BY public.categories_master.category_id;
ALTER SEQUENCE public.subcategories_master_subcategory_id_seq OWNED BY public.subcategories_master.subcategory_id;
ALTER SEQUENCE public.bom_category_mapping_mapping_id_seq OWNED BY public.bom_category_mapping.mapping_id;
ALTER SEQUENCE public.purchase_returns_return_id_seq OWNED BY public.purchase_returns.return_id;
ALTER SEQUENCE public.purchase_return_items_return_item_id_seq OWNED BY public.purchase_return_items.return_item_id;
ALTER SEQUENCE public.transaction_adjustments_adjustment_id_seq OWNED BY public.transaction_adjustments.adjustment_id;

-- ====SECTION====
ALTER TABLE public.batch ADD CONSTRAINT batch_pkey PRIMARY KEY (batch_id);
ALTER TABLE public.batch_cost_details ADD CONSTRAINT batch_cost_details_pkey PRIMARY KEY (cost_detail_id);
ALTER TABLE public.batch_extended_costs ADD CONSTRAINT batch_extended_costs_pkey PRIMARY KEY (cost_id);
ALTER TABLE public.batch_time_tracking ADD CONSTRAINT batch_time_tracking_pkey PRIMARY KEY (tracking_id);
ALTER TABLE public.blend_batch_components ADD CONSTRAINT blend_batch_components_pkey PRIMARY KEY (component_id);
ALTER TABLE public.blend_batches ADD CONSTRAINT blend_batches_pkey PRIMARY KEY (blend_id);
ALTER TABLE public.bom_category_mapping ADD CONSTRAINT bom_category_mapping_pkey PRIMARY KEY (mapping_id);
ALTER TABLE public.categories_master ADD CONSTRAINT categories_master_pkey PRIMARY KEY (category_id);
ALTER TABLE public.cost_element_activities ADD CONSTRAINT cost_element_activities_pkey PRIMARY KEY (id);
ALTER TABLE public.cost_element_categories ADD CONSTRAINT cost_element_categories_pkey PRIMARY KEY (id);
ALTER TABLE public.cost_element_rate_history ADD CONSTRAINT cost_element_rate_history_pkey PRIMARY KEY (history_id);
ALTER TABLE public.cost_element_unit_types ADD CONSTRAINT cost_element_unit_types_pkey PRIMARY KEY (id);
ALTER TABLE public.cost_elements_master ADD CONSTRAINT cost_elements_master_pkey PRIMARY KEY (element_id);
ALTER TABLE public.cost_override_log ADD CONSTRAINT cost_override_log_pkey PRIMARY KEY (log_id);
ALTER TABLE public.customer_ship_to_locations ADD CONSTRAINT customer_ship_to_locations_pkey PRIMARY KEY (ship_to_id);
ALTER TABLE public.customers ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);
ALTER TABLE public.edit_delete_rules ADD CONSTRAINT edit_delete_rules_pkey PRIMARY KEY (rule_id);
ALTER TABLE public.field_edit_rules ADD CONSTRAINT field_edit_rules_pkey PRIMARY KEY (rule_id);
ALTER TABLE public.inventory ADD CONSTRAINT inventory_pkey PRIMARY KEY (inventory_id);
ALTER TABLE public.locations_master ADD CONSTRAINT locations_master_pkey PRIMARY KEY (location_id);
ALTER TABLE public.masters_audit_log ADD CONSTRAINT masters_audit_log_pkey PRIMARY KEY (audit_id);
ALTER TABLE public.material_tags ADD CONSTRAINT material_tags_pkey PRIMARY KEY (material_id, tag_id);
ALTER TABLE public.material_writeoffs ADD CONSTRAINT material_writeoffs_pkey PRIMARY KEY (writeoff_id);
ALTER TABLE public.materials ADD CONSTRAINT materials_pkey PRIMARY KEY (material_id);
ALTER TABLE public.oil_cake_inventory ADD CONSTRAINT oil_cake_inventory_pkey PRIMARY KEY (cake_inventory_id);
ALTER TABLE public.oil_cake_sale_allocations ADD CONSTRAINT oil_cake_sale_allocations_pkey PRIMARY KEY (allocation_id);
ALTER TABLE public.oil_cake_sales ADD CONSTRAINT oil_cake_sales_pkey PRIMARY KEY (sale_id);
ALTER TABLE public.opening_balances ADD CONSTRAINT opening_balances_pkey PRIMARY KEY (balance_id);
ALTER TABLE public.package_sizes_master ADD CONSTRAINT package_sizes_master_pkey PRIMARY KEY (size_id);
ALTER TABLE public.production_units ADD CONSTRAINT production_units_pkey PRIMARY KEY (unit_id);
ALTER TABLE public.products ADD CONSTRAINT products_pkey PRIMARY KEY (product_id);
ALTER TABLE public.purchase_items ADD CONSTRAINT purchase_items_pkey PRIMARY KEY (item_id);
ALTER TABLE public.purchase_return_items ADD CONSTRAINT purchase_return_items_pkey PRIMARY KEY (return_item_id);
ALTER TABLE public.purchase_returns ADD CONSTRAINT purchase_returns_pkey PRIMARY KEY (return_id);
ALTER TABLE public.purchases ADD CONSTRAINT purchases_pkey PRIMARY KEY (purchase_id);
ALTER TABLE public.recipes ADD CONSTRAINT recipes_pkey PRIMARY KEY (recipe_id);
ALTER TABLE public.seed_batch_tracking ADD CONSTRAINT seed_batch_tracking_pkey PRIMARY KEY (seed_purchase_code);
ALTER TABLE public.serial_number_tracking ADD CONSTRAINT serial_number_tracking_pkey PRIMARY KEY (id);
ALTER TABLE public.sku_bom_details ADD CONSTRAINT sku_bom_details_pkey PRIMARY KEY (detail_id);
ALTER TABLE public.sku_bom_master ADD CONSTRAINT sku_bom_master_pkey PRIMARY KEY (bom_id);
ALTER TABLE public.sku_cost_overrides ADD CONSTRAINT sku_cost_overrides_pkey PRIMARY KEY (override_id);
ALTER TABLE public.sku_expiry_tracking ADD CONSTRAINT sku_expiry_tracking_pkey PRIMARY KEY (tracking_id);
ALTER TABLE public.sku_inventory ADD CONSTRAINT sku_inventory_pkey PRIMARY KEY (inventory_id);
ALTER TABLE public.sku_master ADD CONSTRAINT sku_master_pkey PRIMARY KEY (sku_id);
ALTER TABLE public.sku_material_consumption ADD CONSTRAINT sku_material_consumption_pkey PRIMARY KEY (consumption_id);
ALTER TABLE public.sku_mrp_history ADD CONSTRAINT sku_mrp_history_pkey PRIMARY KEY (mrp_id);
ALTER TABLE public.sku_oil_allocation ADD CONSTRAINT sku_oil_allocation_pkey PRIMARY KEY (allocation_id);
ALTER TABLE public.sku_outbound ADD CONSTRAINT sku_outbound_pkey PRIMARY KEY (outbound_id);
ALTER TABLE public.sku_outbound_items ADD CONSTRAINT sku_outbound_items_pkey PRIMARY KEY (item_id);
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_pkey PRIMARY KEY (production_id);
ALTER TABLE public.subcategories_master ADD CONSTRAINT subcategories_master_pkey PRIMARY KEY (subcategory_id);
ALTER TABLE public.suppliers ADD CONSTRAINT suppliers_pkey PRIMARY KEY (supplier_id);
ALTER TABLE public.system_configuration ADD CONSTRAINT system_configuration_pkey PRIMARY KEY (config_id);
ALTER TABLE public.tags ADD CONSTRAINT tags_pkey PRIMARY KEY (tag_id);
ALTER TABLE public.transaction_adjustments ADD CONSTRAINT transaction_adjustments_pkey PRIMARY KEY (adjustment_id);
ALTER TABLE public.transaction_audit_log ADD CONSTRAINT transaction_audit_log_pkey PRIMARY KEY (audit_id);
ALTER TABLE public.uom_master ADD CONSTRAINT uom_master_pkey PRIMARY KEY (uom_id);
ALTER TABLE public.writeoff_impact_tracking ADD CONSTRAINT writeoff_impact_tracking_pkey PRIMARY KEY (tracking_id);
ALTER TABLE public.writeoff_monthly_summary ADD CONSTRAINT writeoff_monthly_summary_pkey PRIMARY KEY (summary_id);
ALTER TABLE public.writeoff_reasons ADD CONSTRAINT writeoff_reasons_pkey PRIMARY KEY (reason_code);
ALTER TABLE public.year_end_closing ADD CONSTRAINT year_end_closing_pkey PRIMARY KEY (closing_id);
ALTER TABLE public.yield_ranges ADD CONSTRAINT yield_ranges_pkey PRIMARY KEY (yield_id);
ALTER TABLE public.batch ADD CONSTRAINT batch_batch_code_key UNIQUE (batch_code);
ALTER TABLE public.batch ADD CONSTRAINT batch_traceable_code_key UNIQUE (traceable_code);
ALTER TABLE public.blend_batches ADD CONSTRAINT blend_batches_blend_code_key UNIQUE (blend_code);
ALTER TABLE public.bom_category_mapping ADD CONSTRAINT bom_category_mapping_bom_category_key UNIQUE (bom_category);
ALTER TABLE public.categories_master ADD CONSTRAINT categories_master_category_name_key UNIQUE (category_name);
ALTER TABLE public.cost_element_activities ADD CONSTRAINT cost_element_activities_activity_name_key UNIQUE (activity_name);
ALTER TABLE public.cost_element_categories ADD CONSTRAINT cost_element_categories_category_name_key UNIQUE (category_name);
ALTER TABLE public.cost_element_unit_types ADD CONSTRAINT cost_element_unit_types_unit_type_key UNIQUE (unit_type);
ALTER TABLE public.cost_elements_master ADD CONSTRAINT cost_elements_master_element_name_key UNIQUE (element_name);
ALTER TABLE public.customer_ship_to_locations ADD CONSTRAINT customer_ship_to_locations_location_code_key UNIQUE (location_code);
ALTER TABLE public.customers ADD CONSTRAINT customers_customer_code_key UNIQUE (customer_code);
ALTER TABLE public.field_edit_rules ADD CONSTRAINT field_edit_rules_table_name_field_name_key UNIQUE (table_name, field_name);
ALTER TABLE public.locations_master ADD CONSTRAINT locations_master_location_code_key UNIQUE (location_code);
ALTER TABLE public.materials ADD CONSTRAINT materials_short_code_key UNIQUE (short_code);
ALTER TABLE public.opening_balances ADD CONSTRAINT unique_material_balance_date UNIQUE (material_id, balance_date);
ALTER TABLE public.package_sizes_master ADD CONSTRAINT package_sizes_master_size_code_key UNIQUE (size_code);
ALTER TABLE public.production_units ADD CONSTRAINT production_units_short_code_key UNIQUE (short_code);
ALTER TABLE public.purchase_returns ADD CONSTRAINT purchase_returns_return_code_key UNIQUE (return_code);
ALTER TABLE public.purchases ADD CONSTRAINT purchases_traceable_code_key UNIQUE (traceable_code);
ALTER TABLE public.serial_number_tracking ADD CONSTRAINT serial_number_tracking_material_id_supplier_id_financial_ye_key UNIQUE (material_id, supplier_id, financial_year);
ALTER TABLE public.sku_bom_master ADD CONSTRAINT sku_bom_master_sku_id_version_number_key UNIQUE (sku_id, version_number);
ALTER TABLE public.sku_inventory ADD CONSTRAINT unique_sku_location UNIQUE (sku_id, location_id);
ALTER TABLE public.sku_master ADD CONSTRAINT sku_master_sku_code_key UNIQUE (sku_code);
ALTER TABLE public.sku_outbound ADD CONSTRAINT sku_outbound_outbound_code_key UNIQUE (outbound_code);
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_production_code_key UNIQUE (production_code);
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_traceable_code_key UNIQUE (traceable_code);
ALTER TABLE public.subcategories_master ADD CONSTRAINT subcategories_master_category_id_subcategory_name_key UNIQUE (category_id, subcategory_name);
ALTER TABLE public.subcategories_master ADD CONSTRAINT subcategories_master_subcategory_code_key UNIQUE (subcategory_code);
ALTER TABLE public.suppliers ADD CONSTRAINT suppliers_short_code_key UNIQUE (short_code);
ALTER TABLE public.suppliers ADD CONSTRAINT suppliers_supplier_name_key UNIQUE (supplier_name);
ALTER TABLE public.system_configuration ADD CONSTRAINT system_configuration_config_key_key UNIQUE (config_key);
ALTER TABLE public.tags ADD CONSTRAINT tags_tag_name_key UNIQUE (tag_name);
ALTER TABLE public.transaction_adjustments ADD CONSTRAINT transaction_adjustments_adjustment_code_key UNIQUE (adjustment_code);
ALTER TABLE public.uom_master ADD CONSTRAINT uom_master_uom_code_key UNIQUE (uom_code);
ALTER TABLE public.writeoff_monthly_summary ADD CONSTRAINT unique_month_year UNIQUE (month_year);
ALTER TABLE public.batch ADD CONSTRAINT check_traceable_format CHECK (((traceable_code)::text !~~ 'BATCH-%'::text));
ALTER TABLE public.field_edit_rules ADD CONSTRAINT field_edit_rules_classification_check CHECK (((classification)::text = ANY ((ARRAY['IMMUTABLE'::character varying, 'CONDITIONAL'::character varying, 'SAFE'::character varying])::text[])));
ALTER TABLE public.locations_master ADD CONSTRAINT check_third_party_customer CHECK (((((ownership)::text = 'third_party'::text) AND (customer_id IS NOT NULL)) OR ((ownership)::text = 'own'::text)));
ALTER TABLE public.locations_master ADD CONSTRAINT locations_master_location_type_check CHECK (((location_type)::text = ANY ((ARRAY['factory'::character varying, 'warehouse'::character varying, 'customer'::character varying])::text[])));
ALTER TABLE public.locations_master ADD CONSTRAINT locations_master_ownership_check CHECK (((ownership)::text = ANY ((ARRAY['own'::character varying, 'third_party'::character varying])::text[])));
ALTER TABLE public.materials ADD CONSTRAINT check_material_short_code CHECK (((short_code)::text ~ '^[A-Z]{1,3}-[A-Z]{1,2}$'::text));
ALTER TABLE public.production_units ADD CONSTRAINT check_unit_short_code CHECK (((short_code)::text ~ '^[A-Z]{1,3}$'::text));
ALTER TABLE public.purchase_returns ADD CONSTRAINT purchase_returns_return_type_check CHECK (((return_type)::text = ANY ((ARRAY['quality_issue'::character varying, 'excess_quantity'::character varying, 'wrong_item'::character varying, 'price_dispute'::character varying, 'damaged_goods'::character varying, 'expiry_issue'::character varying])::text[])));
ALTER TABLE public.recipes ADD CONSTRAINT recipes_type_check CHECK (((type)::text = ANY ((ARRAY['Batch'::character varying, 'SKU'::character varying])::text[])));
ALTER TABLE public.sku_bom_details ADD CONSTRAINT sku_bom_details_quantity_per_unit_check CHECK ((quantity_per_unit > (0)::numeric));
ALTER TABLE public.sku_bom_master ADD CONSTRAINT sku_bom_master_version_number_check CHECK ((version_number > 0));
ALTER TABLE public.sku_expiry_tracking ADD CONSTRAINT chk_expiry_valid CHECK ((expiry_date > production_date));
ALTER TABLE public.sku_expiry_tracking ADD CONSTRAINT chk_quantity_valid CHECK (((quantity_remaining >= (0)::numeric) AND (quantity_remaining <= quantity_produced)));
ALTER TABLE public.sku_expiry_tracking ADD CONSTRAINT chk_status_valid CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'near_expiry'::character varying, 'expired'::character varying, 'consumed'::character varying])::text[])));
ALTER TABLE public.sku_master ADD CONSTRAINT chk_mrp_positive CHECK (((mrp_current IS NULL) OR (mrp_current > (0)::numeric)));
ALTER TABLE public.sku_master ADD CONSTRAINT chk_shelf_life_valid CHECK (((shelf_life_months IS NULL) OR ((shelf_life_months >= 1) AND (shelf_life_months <= 60))));
ALTER TABLE public.sku_master ADD CONSTRAINT sku_master_density_check CHECK (((density >= 0.8) AND (density <= 1.0)));
ALTER TABLE public.sku_master ADD CONSTRAINT sku_master_package_size_check CHECK (((package_size)::text = ANY ((ARRAY['500ml'::character varying, '1L'::character varying, '5L'::character varying])::text[])));
ALTER TABLE public.sku_material_consumption ADD CONSTRAINT sku_material_consumption_actual_quantity_check CHECK ((actual_quantity >= (0)::numeric));
ALTER TABLE public.sku_material_consumption ADD CONSTRAINT sku_material_consumption_material_cost_per_unit_check CHECK ((material_cost_per_unit >= (0)::numeric));
ALTER TABLE public.sku_material_consumption ADD CONSTRAINT sku_material_consumption_planned_quantity_check CHECK ((planned_quantity >= (0)::numeric));
ALTER TABLE public.sku_material_consumption ADD CONSTRAINT sku_material_consumption_total_cost_check CHECK ((total_cost >= (0)::numeric));
ALTER TABLE public.sku_mrp_history ADD CONSTRAINT chk_date_validity CHECK (((effective_to IS NULL) OR (effective_to > effective_from)));
ALTER TABLE public.sku_mrp_history ADD CONSTRAINT chk_mrp_history_positive CHECK ((mrp_amount > (0)::numeric));
ALTER TABLE public.sku_oil_allocation ADD CONSTRAINT sku_oil_allocation_allocation_cost_check CHECK ((allocation_cost >= (0)::numeric));
ALTER TABLE public.sku_oil_allocation ADD CONSTRAINT sku_oil_allocation_oil_cost_per_kg_check CHECK ((oil_cost_per_kg >= (0)::numeric));
ALTER TABLE public.sku_oil_allocation ADD CONSTRAINT sku_oil_allocation_quantity_allocated_check CHECK ((quantity_allocated > (0)::numeric));
ALTER TABLE public.sku_oil_allocation ADD CONSTRAINT sku_oil_allocation_source_type_check CHECK (((source_type)::text = ANY ((ARRAY['batch'::character varying, 'blend'::character varying])::text[])));
ALTER TABLE public.sku_outbound ADD CONSTRAINT sku_outbound_status_check CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'confirmed'::character varying, 'dispatched'::character varying, 'delivered'::character varying, 'cancelled'::character varying])::text[])));
ALTER TABLE public.sku_outbound ADD CONSTRAINT sku_outbound_transaction_type_check CHECK (((transaction_type)::text = ANY ((ARRAY['transfer'::character varying, 'sales'::character varying])::text[])));
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_bottles_planned_check CHECK ((bottles_planned > 0));
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_bottles_produced_check CHECK ((bottles_produced > 0));
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_total_oil_quantity_check CHECK ((total_oil_quantity > (0)::numeric));
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_weighted_oil_cost_check CHECK ((weighted_oil_cost >= (0)::numeric));
ALTER TABLE public.suppliers ADD CONSTRAINT check_supplier_short_code CHECK (((short_code)::text ~ '^[A-Z]{3}$'::text));
ALTER TABLE public.transaction_adjustments ADD CONSTRAINT transaction_adjustments_adjustment_type_check CHECK (((adjustment_type)::text = ANY ((ARRAY['quantity_variance'::character varying, 'yield_correction'::character varying, 'cost_adjustment'::character varying, 'quality_adjustment'::character varying, 'measurement_error'::character varying, 'system_correction'::character varying])::text[])));
ALTER TABLE public.transaction_audit_log ADD CONSTRAINT transaction_audit_log_action_check CHECK (((action)::text = ANY ((ARRAY['CREATE'::character varying, 'UPDATE'::character varying, 'DELETE'::character varying, 'SOFT_DELETE'::character varying, 'RESTORE'::character varying])::text[])));
ALTER TABLE public.uom_master ADD CONSTRAINT uom_category_check CHECK (((uom_category)::text = ANY ((ARRAY['Weight'::character varying, 'Count'::character varying, 'Volume'::character varying, 'Other'::character varying])::text[])));
ALTER TABLE public.batch ADD CONSTRAINT batch_recipe_id_fkey FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id);
ALTER TABLE public.batch ADD CONSTRAINT batch_seed_material_id_fkey FOREIGN KEY (seed_material_id) REFERENCES materials(material_id);
ALTER TABLE public.batch_cost_details ADD CONSTRAINT batch_cost_details_batch_id_fkey FOREIGN KEY (batch_id) REFERENCES batch(batch_id) ON DELETE CASCADE;
ALTER TABLE public.batch_extended_costs ADD CONSTRAINT batch_extended_costs_batch_id_fkey FOREIGN KEY (batch_id) REFERENCES batch(batch_id) ON DELETE CASCADE;
ALTER TABLE public.batch_extended_costs ADD CONSTRAINT batch_extended_costs_element_id_fkey FOREIGN KEY (element_id) REFERENCES cost_elements_master(element_id);
ALTER TABLE public.batch_time_tracking ADD CONSTRAINT batch_time_tracking_batch_id_fkey FOREIGN KEY (batch_id) REFERENCES batch(batch_id) ON DELETE CASCADE;
ALTER TABLE public.blend_batch_components ADD CONSTRAINT blend_batch_components_blend_id_fkey FOREIGN KEY (blend_id) REFERENCES blend_batches(blend_id);
ALTER TABLE public.cost_element_rate_history ADD CONSTRAINT cost_element_rate_history_element_id_fkey FOREIGN KEY (element_id) REFERENCES cost_elements_master(element_id);
ALTER TABLE public.cost_elements_master ADD CONSTRAINT cost_elements_master_package_size_id_fkey FOREIGN KEY (package_size_id) REFERENCES package_sizes_master(size_id);
ALTER TABLE public.cost_override_log ADD CONSTRAINT cost_override_log_element_id_fkey FOREIGN KEY (element_id) REFERENCES cost_elements_master(element_id);
ALTER TABLE public.customer_ship_to_locations ADD CONSTRAINT customer_ship_to_locations_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE public.inventory ADD CONSTRAINT inventory_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id);
ALTER TABLE public.inventory ADD CONSTRAINT inventory_product_id_fkey FOREIGN KEY (product_id) REFERENCES products(product_id);
ALTER TABLE public.locations_master ADD CONSTRAINT locations_master_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE public.material_tags ADD CONSTRAINT material_tags_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id) ON DELETE CASCADE;
ALTER TABLE public.material_tags ADD CONSTRAINT material_tags_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES tags(tag_id) ON DELETE CASCADE;
ALTER TABLE public.material_writeoffs ADD CONSTRAINT material_writeoffs_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id) ON DELETE RESTRICT;
ALTER TABLE public.material_writeoffs ADD CONSTRAINT material_writeoffs_reversal_of_fkey FOREIGN KEY (reversal_of) REFERENCES material_writeoffs(writeoff_id);
ALTER TABLE public.material_writeoffs ADD CONSTRAINT material_writeoffs_reversed_by_fkey FOREIGN KEY (reversed_by) REFERENCES material_writeoffs(writeoff_id);
ALTER TABLE public.materials ADD CONSTRAINT fk_materials_unit FOREIGN KEY (unit) REFERENCES uom_master(uom_code) ON UPDATE CASCADE ON DELETE RESTRICT;
ALTER TABLE public.materials ADD CONSTRAINT materials_subcategory_id_fkey FOREIGN KEY (subcategory_id) REFERENCES subcategories_master(subcategory_id);
ALTER TABLE public.materials ADD CONSTRAINT materials_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);
ALTER TABLE public.oil_cake_inventory ADD CONSTRAINT oil_cake_inventory_batch_id_fkey FOREIGN KEY (batch_id) REFERENCES batch(batch_id);
ALTER TABLE public.oil_cake_sale_allocations ADD CONSTRAINT oil_cake_sale_allocations_batch_id_fkey FOREIGN KEY (batch_id) REFERENCES batch(batch_id);
ALTER TABLE public.oil_cake_sale_allocations ADD CONSTRAINT oil_cake_sale_allocations_sale_id_fkey FOREIGN KEY (sale_id) REFERENCES oil_cake_sales(sale_id);
ALTER TABLE public.opening_balances ADD CONSTRAINT opening_balances_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id) ON DELETE RESTRICT;
ALTER TABLE public.purchase_items ADD CONSTRAINT purchase_items_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id);
ALTER TABLE public.purchase_items ADD CONSTRAINT purchase_items_purchase_id_fkey FOREIGN KEY (purchase_id) REFERENCES purchases(purchase_id) ON DELETE CASCADE;
ALTER TABLE public.purchase_return_items ADD CONSTRAINT purchase_return_items_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id);
ALTER TABLE public.purchase_return_items ADD CONSTRAINT purchase_return_items_original_item_id_fkey FOREIGN KEY (original_item_id) REFERENCES purchase_items(item_id);
ALTER TABLE public.purchase_return_items ADD CONSTRAINT purchase_return_items_return_id_fkey FOREIGN KEY (return_id) REFERENCES purchase_returns(return_id);
ALTER TABLE public.purchase_returns ADD CONSTRAINT purchase_returns_original_purchase_id_fkey FOREIGN KEY (original_purchase_id) REFERENCES purchases(purchase_id);
ALTER TABLE public.purchase_returns ADD CONSTRAINT purchase_returns_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);
ALTER TABLE public.purchases ADD CONSTRAINT purchases_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id);
ALTER TABLE public.purchases ADD CONSTRAINT purchases_replaces_fkey FOREIGN KEY (replaces) REFERENCES purchases(purchase_id);
ALTER TABLE public.purchases ADD CONSTRAINT purchases_reversal_of_fkey FOREIGN KEY (reversal_of) REFERENCES purchases(purchase_id);
ALTER TABLE public.purchases ADD CONSTRAINT purchases_reversed_by_fkey FOREIGN KEY (reversed_by) REFERENCES purchases(purchase_id);
ALTER TABLE public.purchases ADD CONSTRAINT purchases_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);
ALTER TABLE public.recipes ADD CONSTRAINT recipes_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id);
ALTER TABLE public.serial_number_tracking ADD CONSTRAINT serial_number_tracking_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id);
ALTER TABLE public.serial_number_tracking ADD CONSTRAINT serial_number_tracking_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);
ALTER TABLE public.sku_bom_details ADD CONSTRAINT sku_bom_details_bom_id_fkey FOREIGN KEY (bom_id) REFERENCES sku_bom_master(bom_id) ON DELETE CASCADE;
ALTER TABLE public.sku_bom_details ADD CONSTRAINT sku_bom_details_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id);
ALTER TABLE public.sku_bom_master ADD CONSTRAINT sku_bom_master_sku_id_fkey FOREIGN KEY (sku_id) REFERENCES sku_master(sku_id) ON DELETE CASCADE;
ALTER TABLE public.sku_cost_overrides ADD CONSTRAINT sku_cost_overrides_element_id_fkey FOREIGN KEY (element_id) REFERENCES cost_elements_master(element_id);
ALTER TABLE public.sku_cost_overrides ADD CONSTRAINT sku_cost_overrides_production_id_fkey FOREIGN KEY (production_id) REFERENCES sku_production(production_id) ON DELETE CASCADE;
ALTER TABLE public.sku_expiry_tracking ADD CONSTRAINT sku_expiry_tracking_location_id_fkey FOREIGN KEY (location_id) REFERENCES locations_master(location_id);
ALTER TABLE public.sku_expiry_tracking ADD CONSTRAINT sku_expiry_tracking_production_id_fkey FOREIGN KEY (production_id) REFERENCES sku_production(production_id);
ALTER TABLE public.sku_expiry_tracking ADD CONSTRAINT sku_expiry_tracking_sku_id_fkey FOREIGN KEY (sku_id) REFERENCES sku_master(sku_id);
ALTER TABLE public.sku_inventory ADD CONSTRAINT sku_inventory_location_id_fkey FOREIGN KEY (location_id) REFERENCES locations_master(location_id);
ALTER TABLE public.sku_inventory ADD CONSTRAINT sku_inventory_production_id_fkey FOREIGN KEY (production_id) REFERENCES sku_production(production_id);
ALTER TABLE public.sku_inventory ADD CONSTRAINT sku_inventory_sku_id_fkey FOREIGN KEY (sku_id) REFERENCES sku_master(sku_id);
ALTER TABLE public.sku_material_consumption ADD CONSTRAINT sku_material_consumption_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id);
ALTER TABLE public.sku_material_consumption ADD CONSTRAINT sku_material_consumption_production_id_fkey FOREIGN KEY (production_id) REFERENCES sku_production(production_id) ON DELETE CASCADE;
ALTER TABLE public.sku_mrp_history ADD CONSTRAINT sku_mrp_history_sku_id_fkey FOREIGN KEY (sku_id) REFERENCES sku_master(sku_id);
ALTER TABLE public.sku_oil_allocation ADD CONSTRAINT sku_oil_allocation_production_id_fkey FOREIGN KEY (production_id) REFERENCES sku_production(production_id) ON DELETE CASCADE;
ALTER TABLE public.sku_outbound ADD CONSTRAINT sku_outbound_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE public.sku_outbound ADD CONSTRAINT sku_outbound_from_location_id_fkey FOREIGN KEY (from_location_id) REFERENCES locations_master(location_id);
ALTER TABLE public.sku_outbound ADD CONSTRAINT sku_outbound_ship_to_location_id_fkey FOREIGN KEY (ship_to_location_id) REFERENCES customer_ship_to_locations(ship_to_id);
ALTER TABLE public.sku_outbound ADD CONSTRAINT sku_outbound_to_location_id_fkey FOREIGN KEY (to_location_id) REFERENCES locations_master(location_id);
ALTER TABLE public.sku_outbound_items ADD CONSTRAINT sku_outbound_items_outbound_id_fkey FOREIGN KEY (outbound_id) REFERENCES sku_outbound(outbound_id) ON DELETE CASCADE;
ALTER TABLE public.sku_outbound_items ADD CONSTRAINT sku_outbound_items_sku_id_fkey FOREIGN KEY (sku_id) REFERENCES sku_master(sku_id);
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_bom_id_fkey FOREIGN KEY (bom_id) REFERENCES sku_bom_master(bom_id);
ALTER TABLE public.sku_production ADD CONSTRAINT sku_production_sku_id_fkey FOREIGN KEY (sku_id) REFERENCES sku_master(sku_id);
ALTER TABLE public.subcategories_master ADD CONSTRAINT subcategories_master_category_id_fkey FOREIGN KEY (category_id) REFERENCES categories_master(category_id) ON DELETE CASCADE;
ALTER TABLE public.year_end_closing ADD CONSTRAINT year_end_closing_material_id_fkey FOREIGN KEY (material_id) REFERENCES materials(material_id);

-- ====SECTION====
CREATE INDEX idx_sku_active ON public.sku_master USING btree (is_active);
CREATE INDEX idx_material_writeoffs_material ON public.material_writeoffs USING btree (material_id);
CREATE INDEX idx_bom_details_bom ON public.sku_bom_details USING btree (bom_id);
CREATE INDEX idx_trans_audit_user ON public.transaction_audit_log USING btree (changed_by);
CREATE INDEX idx_blend_batches_date ON public.blend_batches USING btree (blend_date);
CREATE INDEX idx_writeoffs_date ON public.material_writeoffs USING btree (writeoff_date);
CREATE INDEX idx_batch_cost_details_batch_id ON public.batch_cost_details USING btree (batch_id);
CREATE INDEX idx_purchases_batch_number ON public.purchases USING btree (batch_number);
CREATE INDEX idx_sku_inventory_sku ON public.sku_inventory USING btree (sku_id);
CREATE INDEX idx_bom_current ON public.sku_bom_master USING btree (sku_id, is_current) WHERE (is_current = true);
CREATE INDEX idx_audit_table_record ON public.masters_audit_log USING btree (table_name, record_id);
CREATE INDEX idx_outbound_customer ON public.sku_outbound USING btree (customer_id);
CREATE INDEX idx_batch_time_tracking_date ON public.batch_time_tracking USING btree (start_datetime);
CREATE INDEX idx_purchases_purchase_date ON public.purchases USING btree (purchase_date);
CREATE INDEX idx_sku_package_size ON public.sku_master USING btree (package_size);
CREATE INDEX idx_seed_batch_tracking_material ON public.seed_batch_tracking USING btree (material_id);
CREATE INDEX idx_material_tags_material_id ON public.material_tags USING btree (material_id);
CREATE INDEX idx_blend_batches_code ON public.blend_batches USING btree (blend_code);
CREATE INDEX idx_customers_code ON public.customers USING btree (customer_code);
CREATE INDEX idx_materials_supplier_id ON public.materials USING btree (supplier_id);
CREATE INDEX idx_uom_active ON public.uom_master USING btree (is_active);
CREATE INDEX idx_trans_audit_table_record ON public.transaction_audit_log USING btree (table_name, record_id);
CREATE INDEX idx_cost_elements_category ON public.cost_elements_master USING btree (category);
CREATE INDEX idx_audit_date ON public.masters_audit_log USING btree (changed_at DESC);
CREATE INDEX idx_purchases_reversal_status ON public.purchases USING btree (reversal_status);
CREATE INDEX idx_purchase_returns_supplier ON public.purchase_returns USING btree (supplier_id);
CREATE INDEX idx_material_consumption_production ON public.sku_material_consumption USING btree (production_id);
CREATE INDEX idx_inventory_oil_type ON public.inventory USING btree (oil_type);
CREATE INDEX idx_bom_details_material ON public.sku_bom_details USING btree (material_id);
CREATE INDEX idx_mrp_history_dates ON public.sku_mrp_history USING btree (effective_from, effective_to);
CREATE INDEX idx_audit_user ON public.masters_audit_log USING btree (changed_by);
CREATE INDEX idx_batch_extended_costs_batch ON public.batch_extended_costs USING btree (batch_id);
CREATE INDEX idx_locations_customer ON public.locations_master USING btree (customer_id);
CREATE INDEX idx_trans_audit_action ON public.transaction_audit_log USING btree (action);
CREATE INDEX idx_ship_to_customer ON public.customer_ship_to_locations USING btree (customer_id);
CREATE INDEX idx_batch_time_tracking_batch ON public.batch_time_tracking USING btree (batch_id);
CREATE INDEX idx_cost_elements_active ON public.cost_elements_master USING btree (is_active, applicable_to);
CREATE INDEX idx_audit_action ON public.masters_audit_log USING btree (action);
CREATE INDEX idx_audit_session ON public.masters_audit_log USING btree (session_id);
CREATE INDEX idx_cost_elements_module_specific ON public.cost_elements_master USING btree (module_specific);
CREATE INDEX idx_sku_production_date ON public.sku_production USING btree (production_date DESC);
CREATE INDEX idx_opening_balances_material ON public.opening_balances USING btree (material_id);
CREATE INDEX idx_cost_elements_activity ON public.cost_elements_master USING btree (activity);
CREATE INDEX idx_sku_inventory_status ON public.sku_inventory USING btree (status);
CREATE INDEX idx_cost_override_production ON public.sku_cost_overrides USING btree (production_id);
CREATE INDEX idx_suppliers_active ON public.suppliers USING btree (is_active);
CREATE INDEX idx_purchase_items_purchase_id ON public.purchase_items USING btree (purchase_id);
CREATE INDEX idx_outbound_to_location ON public.sku_outbound USING btree (to_location_id);
CREATE INDEX idx_locations_type ON public.locations_master USING btree (location_type);
CREATE INDEX idx_customers_active ON public.customers USING btree (is_active);
CREATE INDEX idx_ship_to_active ON public.customer_ship_to_locations USING btree (is_active);
CREATE INDEX idx_expiry_tracking_expiry ON public.sku_expiry_tracking USING btree (expiry_date);
CREATE INDEX idx_writeoff_impact_date ON public.writeoff_impact_tracking USING btree (calculation_date DESC);
CREATE INDEX idx_outbound_items_outbound ON public.sku_outbound_items USING btree (outbound_id);
CREATE INDEX idx_cost_override_date ON public.cost_override_log USING btree (override_datetime);
CREATE INDEX idx_outbound_ship_to ON public.sku_outbound USING btree (ship_to_location_id);
CREATE INDEX idx_purchase_returns_status ON public.purchase_returns USING btree (status);
CREATE INDEX idx_outbound_items_sku ON public.sku_outbound_items USING btree (sku_id);
CREATE INDEX idx_expiry_tracking_status ON public.sku_expiry_tracking USING btree (status);
CREATE INDEX idx_blend_components_source ON public.blend_batch_components USING btree (source_batch_id);
CREATE INDEX idx_purchase_return_items_material ON public.purchase_return_items USING btree (material_id);
CREATE INDEX idx_year_end_material ON public.year_end_closing USING btree (material_id);
CREATE INDEX idx_outbound_from_location ON public.sku_outbound USING btree (from_location_id);
CREATE INDEX idx_trans_audit_date ON public.transaction_audit_log USING btree (changed_at DESC);
CREATE INDEX idx_expiry_tracking_production ON public.sku_expiry_tracking USING btree (production_id);
CREATE INDEX idx_expiry_tracking_sku ON public.sku_expiry_tracking USING btree (sku_id);
CREATE INDEX idx_year_end_fy ON public.year_end_closing USING btree (financial_year);
CREATE INDEX idx_writeoffs_reference ON public.material_writeoffs USING btree (reference_type, reference_id);
CREATE INDEX idx_locations_ownership ON public.locations_master USING btree (ownership);
CREATE INDEX idx_batch_oil_type ON public.batch USING btree (oil_type);
CREATE UNIQUE INDEX idx_unique_table_field_rule ON public.edit_delete_rules USING btree (table_name, field_name);
CREATE INDEX idx_opening_balances_date ON public.opening_balances USING btree (balance_date);
CREATE INDEX idx_year_end_status ON public.year_end_closing USING btree (status);
CREATE INDEX idx_opening_balances_processed ON public.opening_balances USING btree (is_processed);
CREATE INDEX idx_writeoffs_material_id ON public.material_writeoffs USING btree (material_id);
CREATE INDEX idx_purchase_returns_date ON public.purchase_returns USING btree (return_date);
CREATE INDEX idx_outbound_date ON public.sku_outbound USING btree (outbound_date);
CREATE INDEX idx_writeoff_reasons_active ON public.writeoff_reasons USING btree (is_active);
CREATE INDEX idx_tags_active ON public.tags USING btree (is_active);
CREATE INDEX idx_materials_active ON public.materials USING btree (is_active);
CREATE INDEX idx_outbound_type ON public.sku_outbound USING btree (transaction_type);
CREATE INDEX idx_uom_code ON public.uom_master USING btree (uom_code);
CREATE INDEX idx_batch_production_date ON public.batch USING btree (production_date);
CREATE INDEX idx_blend_components_blend ON public.blend_batch_components USING btree (blend_id);
CREATE INDEX idx_material_tags_tag_id ON public.material_tags USING btree (tag_id);
CREATE INDEX idx_oil_cake_inventory_batch_id ON public.oil_cake_inventory USING btree (batch_id);
CREATE INDEX idx_mrp_history_sku ON public.sku_mrp_history USING btree (sku_id);
CREATE INDEX idx_sku_inventory_production ON public.sku_inventory USING btree (production_id);
CREATE INDEX idx_purchase_items_material_id ON public.purchase_items USING btree (material_id);
CREATE INDEX idx_outbound_status ON public.sku_outbound USING btree (status);
CREATE INDEX idx_writeoff_monthly_year ON public.writeoff_monthly_summary USING btree (month_year DESC);
CREATE INDEX idx_adjustments_type ON public.transaction_adjustments USING btree (transaction_type, original_transaction_id);
CREATE INDEX idx_sku_inventory_location ON public.sku_inventory USING btree (location_id);
CREATE INDEX idx_cost_override_module ON public.cost_override_log USING btree (module_name, record_id);
CREATE INDEX idx_material_writeoffs_date ON public.material_writeoffs USING btree (writeoff_date DESC);
CREATE INDEX idx_expiry_tracking_location ON public.sku_expiry_tracking USING btree (location_id);
CREATE INDEX idx_purchases_supplier_name ON public.purchases USING btree (supplier_name);
CREATE INDEX idx_opening_balances_fy ON public.opening_balances USING btree (financial_year);
CREATE INDEX idx_material_writeoffs_reason ON public.material_writeoffs USING btree (reason_code);
CREATE INDEX idx_batch_extended_costs_element ON public.batch_extended_costs USING btree (element_id);
CREATE INDEX idx_mrp_history_current ON public.sku_mrp_history USING btree (is_current) WHERE (is_current = true);
CREATE INDEX idx_oil_allocation_production ON public.sku_oil_allocation USING btree (production_id);
CREATE INDEX idx_sku_production_sku ON public.sku_production USING btree (sku_id);
CREATE INDEX idx_outbound_items_allocation ON public.sku_outbound_items USING gin (allocation_data);
CREATE INDEX idx_sku_inventory_expiry ON public.sku_inventory USING btree (expiry_date);
CREATE INDEX idx_sku_oil_type ON public.sku_master USING btree (oil_type);

-- ====SECTION====
CREATE OR REPLACE FUNCTION public.log_masters_changes()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_old_values JSONB;
    v_new_values JSONB;
    v_changed_fields TEXT[];
BEGIN
    -- Determine the action
    IF TG_OP = 'DELETE' THEN
        v_old_values = to_jsonb(OLD);
        INSERT INTO masters_audit_log (
            table_name, record_id, action, old_values, changed_by, changed_at
        ) VALUES (
            TG_TABLE_NAME, OLD.material_id, 'DELETE', v_old_values, 
            current_setting('app.current_user', true), CURRENT_TIMESTAMP
        );
        RETURN OLD;
        
    ELSIF TG_OP = 'UPDATE' THEN
        v_old_values = to_jsonb(OLD);
        v_new_values = to_jsonb(NEW);
        
        -- Get list of changed fields
        SELECT array_agg(key) INTO v_changed_fields
        FROM jsonb_each(v_old_values) o
        FULL OUTER JOIN jsonb_each(v_new_values) n USING (key)
        WHERE o.value IS DISTINCT FROM n.value;
        
        -- Only log if there are actual changes
        IF array_length(v_changed_fields, 1) > 0 THEN
            INSERT INTO masters_audit_log (
                table_name, record_id, action, old_values, new_values, 
                changed_fields, changed_by, changed_at
            ) VALUES (
                TG_TABLE_NAME, NEW.material_id, 'UPDATE', v_old_values, v_new_values,
                v_changed_fields, current_setting('app.current_user', true), CURRENT_TIMESTAMP
            );
        END IF;
        RETURN NEW;
        
    ELSIF TG_OP = 'INSERT' THEN
        v_new_values = to_jsonb(NEW);
        INSERT INTO masters_audit_log (
            table_name, record_id, action, new_values, changed_by, changed_at
        ) VALUES (
            TG_TABLE_NAME, NEW.material_id, 'INSERT', v_new_values,
            current_setting('app.current_user', true), CURRENT_TIMESTAMP
        );
        RETURN NEW;
    END IF;
    
    RETURN NULL;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.calculate_variance()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
    NEW.variance_quantity = NEW.actual_quantity - NEW.planned_quantity;
    RETURN NEW;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.calculate_expiry_date(production_date_int integer, shelf_life_months integer)
 RETURNS integer
 LANGUAGE plpgsql
 IMMUTABLE
AS $function$
DECLARE
    production_date DATE;
    expiry_date DATE;
BEGIN
    -- Convert integer days since epoch to date
    production_date := DATE '1970-01-01' + production_date_int * INTERVAL '1 day';
    
    -- Add months to get expiry date
    expiry_date := production_date + (shelf_life_months || ' months')::INTERVAL;
    
    -- Convert back to integer days since epoch
    RETURN EXTRACT(EPOCH FROM expiry_date)::INTEGER / 86400;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.get_days_to_expiry(expiry_date_int integer)
 RETURNS integer
 LANGUAGE plpgsql
AS $function$
BEGIN
    RETURN expiry_date_int - (EXTRACT(EPOCH FROM CURRENT_DATE)::INTEGER / 86400);
END;
$function$
;

CREATE OR REPLACE FUNCTION public.get_expiry_status(expiry_date_int integer)
 RETURNS character varying
 LANGUAGE plpgsql
AS $function$
DECLARE
    days_to_expiry INTEGER;
BEGIN
    days_to_expiry := get_days_to_expiry(expiry_date_int);
    
    IF days_to_expiry <= 0 THEN
        RETURN 'expired';
    ELSIF days_to_expiry <= 30 THEN
        RETURN 'critical';
    ELSIF days_to_expiry <= 60 THEN
        RETURN 'warning';
    ELSIF days_to_expiry <= 90 THEN
        RETURN 'caution';
    ELSE
        RETURN 'normal';
    END IF;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.update_mrp_history()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
    -- If MRP has changed
    IF NEW.mrp_current IS DISTINCT FROM OLD.mrp_current AND NEW.mrp_current IS NOT NULL THEN
        -- Mark previous entry as not current
        UPDATE sku_mrp_history 
        SET is_current = false,
            effective_to = EXTRACT(EPOCH FROM CURRENT_DATE)::INTEGER / 86400
        WHERE sku_id = NEW.sku_id AND is_current = true;
        
        -- Insert new MRP history entry
        INSERT INTO sku_mrp_history (
            sku_id, 
            mrp_amount, 
            effective_from, 
            is_current,
            changed_by,
            change_reason
        ) VALUES (
            NEW.sku_id,
            NEW.mrp_current,
            EXTRACT(EPOCH FROM CURRENT_DATE)::INTEGER / 86400,
            true,
            CURRENT_USER,
            'MRP Updated via SKU Master'
        );
        
        -- Update the effective date in SKU master
        NEW.mrp_effective_date = EXTRACT(EPOCH FROM CURRENT_DATE)::INTEGER / 86400;
    END IF;
    
    RETURN NEW;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.get_current_day_number()
 RETURNS integer
 LANGUAGE plpgsql
AS $function$
BEGIN
    -- Calculate days since 1970-01-01 (epoch)
    RETURN (CURRENT_DATE - DATE '1970-01-01')::INTEGER;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.calculate_writeoff_impact()
 RETURNS TABLE(total_writeoffs numeric, total_production numeric, impact_per_kg numeric, writeoff_percentage numeric)
 LANGUAGE plpgsql
AS $function$
BEGIN
    RETURN QUERY
    SELECT 
        COALESCE(SUM(mw.net_loss), 0) as total_writeoffs,
        COALESCE((SELECT SUM(oil_yield) FROM batch), 0) as total_production,
        CASE 
            WHEN COALESCE((SELECT SUM(oil_yield) FROM batch), 0) > 0 
            THEN ROUND(
                COALESCE(SUM(mw.net_loss), 0) / 
                COALESCE((SELECT SUM(oil_yield) FROM batch), 1), 
                4
            )
            ELSE 0 
        END as impact_per_kg,
        CASE 
            WHEN COALESCE((SELECT SUM(oil_yield * oil_cost_per_kg) FROM batch), 0) > 0 
            THEN ROUND(
                (COALESCE(SUM(mw.net_loss), 0) / 
                 COALESCE((SELECT SUM(oil_yield * oil_cost_per_kg) FROM batch), 1)) * 100, 
                2
            )
            ELSE 0 
        END as writeoff_percentage
    FROM material_writeoffs mw;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.update_writeoff_monthly_summary(p_month_year integer)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_month_start_days INTEGER;
    v_month_end_days INTEGER;
    v_month_writeoffs DECIMAL;
    v_month_production DECIMAL;
    v_month_writeoff_count INTEGER;
    v_cumulative_writeoffs DECIMAL;
    v_cumulative_production DECIMAL;
    v_top_reason RECORD;
BEGIN
    -- Calculate month boundaries in days since epoch
    -- First day of month
    v_month_start_days := (
        TO_DATE(p_month_year::text || '01', 'YYYYMMDD') - DATE '1970-01-01'
    )::INTEGER;
    
    -- Last day of month
    v_month_end_days := (
        (TO_DATE(p_month_year::text || '01', 'YYYYMMDD') + INTERVAL '1 month' - INTERVAL '1 day')::DATE 
        - DATE '1970-01-01'
    )::INTEGER;
    
    -- Calculate monthly writeoff values
    SELECT 
        COALESCE(SUM(net_loss), 0),
        COALESCE(COUNT(*), 0)
    INTO v_month_writeoffs, v_month_writeoff_count
    FROM material_writeoffs
    WHERE writeoff_date >= v_month_start_days
      AND writeoff_date <= v_month_end_days;
    
    -- Calculate monthly production
    SELECT 
        COALESCE(SUM(oil_yield), 0) INTO v_month_production
    FROM batch
    WHERE production_date >= v_month_start_days
      AND production_date <= v_month_end_days;
    
    -- Calculate cumulative values up to month end
    SELECT 
        COALESCE(SUM(net_loss), 0) INTO v_cumulative_writeoffs
    FROM material_writeoffs
    WHERE writeoff_date <= v_month_end_days;
    
    SELECT 
        COALESCE(SUM(oil_yield), 0) INTO v_cumulative_production
    FROM batch
    WHERE production_date <= v_month_end_days;
    
    -- Get top writeoff reason for the month
    SELECT 
        mw.reason_code,
        COUNT(*) as count,
        SUM(mw.net_loss) as total_value
    INTO v_top_reason
    FROM material_writeoffs mw
    WHERE mw.writeoff_date >= v_month_start_days
      AND mw.writeoff_date <= v_month_end_days
    GROUP BY mw.reason_code
    ORDER BY SUM(mw.net_loss) DESC
    LIMIT 1;
    
    -- Upsert monthly summary
    INSERT INTO writeoff_monthly_summary (
        month_year,
        month_writeoffs,
        month_oil_production,
        month_writeoff_count,
        month_impact_per_kg,
        cumulative_writeoffs,
        cumulative_production,
        cumulative_impact_per_kg,
        top_writeoff_reason,
        top_reason_count,
        top_reason_value
    ) VALUES (
        p_month_year,
        v_month_writeoffs,
        v_month_production,
        v_month_writeoff_count,
        CASE WHEN v_month_production > 0 
             THEN v_month_writeoffs / v_month_production 
             ELSE 0 END,
        v_cumulative_writeoffs,
        v_cumulative_production,
        CASE WHEN v_cumulative_production > 0 
             THEN v_cumulative_writeoffs / v_cumulative_production 
             ELSE 0 END,
        v_top_reason.reason_code,
        v_top_reason.count,
        v_top_reason.total_value
    )
    ON CONFLICT (month_year) 
    DO UPDATE SET
        month_writeoffs = EXCLUDED.month_writeoffs,
        month_oil_production = EXCLUDED.month_oil_production,
        month_writeoff_count = EXCLUDED.month_writeoff_count,
        month_impact_per_kg = EXCLUDED.month_impact_per_kg,
        cumulative_writeoffs = EXCLUDED.cumulative_writeoffs,
        cumulative_production = EXCLUDED.cumulative_production,
        cumulative_impact_per_kg = EXCLUDED.cumulative_impact_per_kg,
        top_writeoff_reason = EXCLUDED.top_writeoff_reason,
        top_reason_count = EXCLUDED.top_reason_count,
        top_reason_value = EXCLUDED.top_reason_value;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.update_writeoff_impact_tracking()
 RETURNS void
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_current_day INTEGER;
    v_total_writeoffs DECIMAL;
    v_total_production DECIMAL;
    v_impact_per_kg DECIMAL;
    v_writeoff_percentage DECIMAL;
    v_material_writeoffs DECIMAL;
    v_damage_writeoffs DECIMAL;
    v_expiry_writeoffs DECIMAL;
    v_quality_writeoffs DECIMAL;
    v_process_loss_writeoffs DECIMAL;
    v_other_writeoffs DECIMAL;
BEGIN
    -- Get current day number
    v_current_day := get_current_day_number();
    
    -- Calculate totals
    SELECT * INTO v_total_writeoffs, v_total_production, v_impact_per_kg, v_writeoff_percentage
    FROM calculate_writeoff_impact();
    
    -- Calculate material writeoffs (from inventory table materials)
    SELECT COALESCE(SUM(mw.net_loss), 0) INTO v_material_writeoffs
    FROM material_writeoffs mw
    WHERE mw.reference_type IS NULL OR mw.reference_type = 'manual';
    
    -- Calculate writeoffs by reason category
    SELECT COALESCE(SUM(mw.net_loss), 0) INTO v_damage_writeoffs
    FROM material_writeoffs mw
    JOIN writeoff_reasons wr ON mw.reason_code = wr.reason_code
    WHERE wr.category = 'Damage';
    
    SELECT COALESCE(SUM(mw.net_loss), 0) INTO v_expiry_writeoffs
    FROM material_writeoffs mw
    JOIN writeoff_reasons wr ON mw.reason_code = wr.reason_code
    WHERE wr.category = 'Expiry';
    
    SELECT COALESCE(SUM(mw.net_loss), 0) INTO v_quality_writeoffs
    FROM material_writeoffs mw
    JOIN writeoff_reasons wr ON mw.reason_code = wr.reason_code
    WHERE wr.category = 'Quality';
    
    SELECT COALESCE(SUM(mw.net_loss), 0) INTO v_process_loss_writeoffs
    FROM material_writeoffs mw
    JOIN writeoff_reasons wr ON mw.reason_code = wr.reason_code
    WHERE wr.category = 'Process Loss';
    
    SELECT COALESCE(SUM(mw.net_loss), 0) INTO v_other_writeoffs
    FROM material_writeoffs mw
    JOIN writeoff_reasons wr ON mw.reason_code = wr.reason_code
    WHERE wr.category = 'Other' OR wr.category IS NULL;
    
    -- Insert new tracking record
    INSERT INTO writeoff_impact_tracking (
        calculation_date,
        total_writeoffs_value,
        total_oil_produced_kg,
        impact_per_kg,
        writeoff_percentage,
        material_writeoffs,
        damage_writeoffs,
        expiry_writeoffs,
        quality_writeoffs,
        process_loss_writeoffs,
        other_writeoffs
    ) VALUES (
        v_current_day,
        v_total_writeoffs,
        v_total_production,
        v_impact_per_kg,
        v_writeoff_percentage,
        v_material_writeoffs,
        v_damage_writeoffs,
        v_expiry_writeoffs,
        v_quality_writeoffs,
        v_process_loss_writeoffs,
        v_other_writeoffs
    );
END;
$function$
;

CREATE OR REPLACE FUNCTION public.update_updated_at_column()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.get_cost_elements_by_activity(p_activity text DEFAULT NULL::text)
 RETURNS TABLE(element_id integer, element_name character varying, category character varying, activity character varying, unit_type character varying, default_rate numeric, calculation_method character varying, is_optional boolean, applicable_to character varying, display_order integer)
 LANGUAGE plpgsql
AS $function$
BEGIN
    RETURN QUERY
    SELECT 
        cem.element_id,
        cem.element_name,
        cem.category,
        cem.activity,
        cem.unit_type,
        cem.default_rate,
        cem.calculation_method,
        cem.is_optional,
        cem.applicable_to,
        cem.display_order
    FROM cost_elements_master cem
    WHERE cem.is_active = true
      AND (p_activity IS NULL OR cem.activity = p_activity)
      AND cem.applicable_to IN ('batch', 'all')
    ORDER BY 
        CASE cem.activity
            WHEN 'Drying' THEN 1
            WHEN 'Crushing' THEN 2
            WHEN 'Filtering' THEN 3
            ELSE 4
        END,
        cem.display_order,
        cem.element_name;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.save_batch_cost_override(p_batch_id integer, p_element_id integer, p_element_name character varying, p_quantity numeric, p_original_rate numeric, p_override_rate numeric DEFAULT NULL::numeric, p_created_by character varying DEFAULT 'System'::character varying)
 RETURNS json
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_actual_rate NUMERIC(10,2);
    v_total_cost NUMERIC(10,2);
    v_cost_id INTEGER;
    v_action TEXT;
BEGIN
    -- Use override rate if provided, otherwise use original rate
    v_actual_rate := COALESCE(p_override_rate, p_original_rate);
    v_total_cost := p_quantity * v_actual_rate;
    
    -- Check if cost already exists
    SELECT cost_id INTO v_cost_id
    FROM batch_extended_costs
    WHERE batch_id = p_batch_id AND element_id = p_element_id;
    
    IF v_cost_id IS NOT NULL THEN
        -- Update existing
        UPDATE batch_extended_costs
        SET quantity_or_hours = p_quantity,
            rate_used = v_actual_rate,
            total_cost = v_total_cost,
            override_reason = CASE 
                WHEN p_override_rate IS NOT NULL THEN 'Manual rate override'
                ELSE NULL
            END,
            created_by = p_created_by
        WHERE cost_id = v_cost_id;
        v_action := 'updated';
    ELSE
        -- Insert new
        INSERT INTO batch_extended_costs (
            batch_id, element_id, element_name,
            quantity_or_hours, rate_used, total_cost,
            is_applied, override_reason, created_by
        ) VALUES (
            p_batch_id, p_element_id, p_element_name,
            p_quantity, v_actual_rate, v_total_cost,
            true,
            CASE WHEN p_override_rate IS NOT NULL THEN 'Manual rate override' ELSE NULL END,
            p_created_by
        )
        RETURNING cost_id INTO v_cost_id;
        v_action := 'created';
    END IF;
    
    -- Log override if applicable
    IF p_override_rate IS NOT NULL AND p_override_rate != p_original_rate THEN
        INSERT INTO cost_override_log (
            module_name, record_id, element_id, element_name,
            original_rate, override_rate, reason, overridden_by
        ) VALUES (
            'batch', p_batch_id, p_element_id, p_element_name,
            p_original_rate, p_override_rate, 'Manual adjustment', p_created_by
        );
    END IF;
    
    -- Return result
    RETURN JSON_BUILD_OBJECT(
        'success', true,
        'cost_id', v_cost_id,
        'action', v_action,
        'total_cost', v_total_cost,
        'rate_used', v_actual_rate
    );
END;
$function$
;

CREATE OR REPLACE FUNCTION public.get_cost_elements_for_stage(p_stage text, p_module text DEFAULT 'batch'::text)
 RETURNS TABLE(element_id integer, element_name character varying, category character varying, activity character varying, unit_type character varying, default_rate numeric, calculation_method character varying, is_optional boolean, module_specific character varying)
 LANGUAGE plpgsql
AS $function$
BEGIN
    -- Map stage names to activities
    IF LOWER(p_stage) = 'drying' THEN
        p_stage := 'Drying';
    ELSIF LOWER(p_stage) = 'crushing' THEN
        p_stage := 'Crushing';
    ELSIF LOWER(p_stage) = 'filtering' THEN
        p_stage := 'Filtering';
    END IF;
    
    RETURN QUERY
    SELECT 
        cem.element_id,
        cem.element_name,
        cem.category,
        cem.activity,
        cem.unit_type,
        cem.default_rate,
        cem.calculation_method,
        cem.is_optional,
        cem.module_specific
    FROM cost_elements_master cem
    WHERE cem.is_active = true
      AND cem.activity = p_stage
      AND cem.applicable_to IN (p_module, 'all')
    ORDER BY cem.display_order, cem.element_name;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.get_batch_cost_summary(p_batch_id integer)
 RETURNS json
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_batch_info JSON;
    v_extended_costs JSON;
    v_warnings JSON;
    v_missing_count INTEGER;
BEGIN
    -- Get batch info
    SELECT JSON_BUILD_OBJECT(
        'batch_id', b.batch_id,
        'batch_code', b.batch_code,
        'oil_type', b.oil_type,
        'production_date', b.production_date,
        'oil_yield', b.oil_yield,
        'total_production_cost', b.total_production_cost,
        'oil_cost_per_kg', b.oil_cost_per_kg
    ) INTO v_batch_info
    FROM batch b
    WHERE b.batch_id = p_batch_id;
    
    -- Get extended costs
    SELECT JSON_AGG(
        JSON_BUILD_OBJECT(
            'element_name', bec.element_name,
            'category', cem.category,
            'activity', cem.activity,
            'quantity', bec.quantity_or_hours,
            'rate', bec.rate_used,
            'total_cost', bec.total_cost,
            'is_applied', bec.is_applied
        )
    ) INTO v_extended_costs
    FROM batch_extended_costs bec
    LEFT JOIN cost_elements_master cem ON bec.element_id = cem.element_id
    WHERE bec.batch_id = p_batch_id;
    
    -- Check for missing required elements
    SELECT COUNT(*) INTO v_missing_count
    FROM cost_elements_master cem
    WHERE cem.is_active = true
      AND cem.is_optional = false
      AND cem.applicable_to IN ('batch', 'all')
      AND NOT EXISTS (
          SELECT 1 FROM batch_extended_costs bec
          WHERE bec.batch_id = p_batch_id
            AND bec.element_id = cem.element_id
      );
    
    -- Get warnings for missing elements
    SELECT JSON_AGG(
        JSON_BUILD_OBJECT(
            'element_name', cem.element_name,
            'activity', cem.activity,
            'default_rate', cem.default_rate,
            'message', cem.element_name || ' not captured (Default: ₹' || cem.default_rate || ')'
        )
    ) INTO v_warnings
    FROM cost_elements_master cem
    WHERE cem.is_active = true
      AND cem.is_optional = false
      AND cem.applicable_to IN ('batch', 'all')
      AND NOT EXISTS (
          SELECT 1 FROM batch_extended_costs bec
          WHERE bec.batch_id = p_batch_id
            AND bec.element_id = cem.element_id
      );
    
    -- Return complete summary
    RETURN JSON_BUILD_OBJECT(
        'batch_info', v_batch_info,
        'extended_costs', COALESCE(v_extended_costs, '[]'::JSON),
        'validation', JSON_BUILD_OBJECT(
            'has_warnings', v_missing_count > 0,
            'warning_count', v_missing_count,
            'warnings', COALESCE(v_warnings, '[]'::JSON)
        )
    );
END;
$function$
;

CREATE OR REPLACE FUNCTION public.validate_batch_dates()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
    -- Check if seed purchase exists before batch production date
    IF NOT EXISTS (
        SELECT 1 FROM purchases p
        JOIN materials m ON m.material_id = ANY(
            SELECT material_id FROM purchase_items 
            WHERE purchase_id = p.purchase_id
        )
        WHERE m.category = 'Seeds'
        AND p.purchase_date <= NEW.production_date
    ) THEN
        RAISE WARNING 'No seed purchases found before batch production date';
    END IF;
    RETURN NEW;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.update_cost_element_rate(p_element_id integer, p_new_rate numeric, p_changed_by character varying DEFAULT 'System'::character varying, p_reason text DEFAULT 'Rate update'::text)
 RETURNS json
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_old_rate NUMERIC(10,2);
    v_element_name VARCHAR(100);
BEGIN
    -- Get current rate
    SELECT default_rate, element_name 
    INTO v_old_rate, v_element_name
    FROM cost_elements_master
    WHERE element_id = p_element_id;
    
    IF v_old_rate IS NULL THEN
        RETURN JSON_BUILD_OBJECT(
            'success', false,
            'error', 'Cost element not found'
        );
    END IF;
    
    -- Update the rate
    UPDATE cost_elements_master
    SET default_rate = p_new_rate,
        updated_at = CURRENT_TIMESTAMP
    WHERE element_id = p_element_id;
    
    -- Log the change
    INSERT INTO cost_element_rate_history (
        element_id, old_rate, new_rate,
        effective_from, changed_by, change_reason
    ) VALUES (
        p_element_id, v_old_rate, p_new_rate,
        CURRENT_DATE, p_changed_by, p_reason
    );
    
    RETURN JSON_BUILD_OBJECT(
        'success', true,
        'element_name', v_element_name,
        'old_rate', v_old_rate,
        'new_rate', p_new_rate,
        'message', 'Rate updated successfully'
    );
END;
$function$
;

CREATE OR REPLACE FUNCTION public.calculate_time_based_costs(p_batch_id integer, p_hours numeric)
 RETURNS TABLE(element_name character varying, hours numeric, rate numeric, total_cost numeric)
 LANGUAGE plpgsql
AS $function$
BEGIN
    RETURN QUERY
    SELECT 
        cem.element_name,
        p_hours,
        cem.default_rate,
        p_hours * cem.default_rate
    FROM cost_elements_master cem
    WHERE cem.calculation_method = 'per_hour'
        AND cem.applicable_to IN ('batch', 'all')
        AND cem.active = true;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.get_fixed_costs_for_batch()
 RETURNS TABLE(element_id integer, element_name character varying, rate numeric)
 LANGUAGE plpgsql
AS $function$
BEGIN
    RETURN QUERY
    SELECT 
        cem.element_id,
        cem.element_name,
        cem.default_rate
    FROM cost_elements_master cem
    WHERE cem.calculation_method = 'fixed'
        AND cem.applicable_to IN ('batch', 'all')
        AND cem.active = true
    ORDER BY cem.display_order;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.generate_return_code(prefix text)
 RETURNS text
 LANGUAGE plpgsql
AS $function$
DECLARE
    return_code TEXT;
    seq_num INTEGER;
BEGIN
    IF prefix = 'PR' THEN
        seq_num := nextval('purchase_return_seq');
    ELSIF prefix = 'ADJ' THEN
        seq_num := nextval('adjustment_seq');
    END IF;
    
    return_code := prefix || '-' || TO_CHAR(CURRENT_DATE, 'YYYY-MM-') || LPAD(seq_num::TEXT, 4, '0');
    RETURN return_code;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.check_purchase_dependencies(p_id integer)
 RETURNS TABLE(has_dependencies boolean, dependency_type text, dependency_count integer)
 LANGUAGE plpgsql
AS $function$
BEGIN
    RETURN QUERY
    SELECT 
        CASE WHEN COUNT(*) > 0 THEN TRUE ELSE FALSE END as has_dependencies,
        'batch_production' as dependency_type,
        COUNT(*)::INTEGER as dependency_count
    FROM batch 
    WHERE seed_purchase_code IN (
        SELECT traceable_code FROM purchases WHERE purchase_id = p_id
    );
END;
$function$
;

CREATE OR REPLACE FUNCTION public.can_edit_record(p_table_name character varying, p_record_id integer)
 RETURNS json
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_result JSON;
    v_can_edit BOOLEAN := TRUE;
    v_can_delete BOOLEAN := TRUE;
    v_reason TEXT := '';
    v_safe_fields TEXT[];
    v_boundary_crossed BOOLEAN;
    v_status VARCHAR(20);
BEGIN
    -- Check table-specific conditions
    IF p_table_name = 'purchases' THEN
        SELECT boundary_crossed, status 
        INTO v_boundary_crossed, v_status
        FROM purchases 
        WHERE purchase_id = p_record_id;
        
        IF v_boundary_crossed THEN
            v_can_edit := FALSE;
            v_can_delete := FALSE;
            v_reason := 'Purchase used in production - locked';
        END IF;
        
    ELSIF p_table_name = 'batch' THEN
        SELECT boundary_crossed, status 
        INTO v_boundary_crossed, v_status
        FROM batch 
        WHERE batch_id = p_record_id;
        
        IF v_boundary_crossed THEN
            v_can_edit := FALSE;
            v_can_delete := FALSE;
            v_reason := 'Batch used in SKU production - locked';
        END IF;
        
    ELSIF p_table_name = 'sku_production' THEN
        SELECT boundary_crossed, status 
        INTO v_boundary_crossed, v_status
        FROM sku_production 
        WHERE production_id = p_record_id;
        
        IF v_boundary_crossed THEN
            v_can_edit := FALSE;
            v_can_delete := FALSE;
            v_reason := 'SKU shipped/invoiced - locked';
        END IF;
        
    ELSIF p_table_name = 'sku_outbound' THEN
        SELECT boundary_crossed, status 
        INTO v_boundary_crossed, v_status
        FROM sku_outbound 
        WHERE outbound_id = p_record_id;
        
        IF v_boundary_crossed THEN
            v_can_edit := FALSE;
            v_can_delete := FALSE;
            v_reason := 'Invoice sent - locked';
        END IF;
    END IF;
    
    -- Check if soft deleted
    IF v_status = 'deleted' THEN
        v_can_edit := FALSE;
        v_can_delete := FALSE;
        v_reason := 'Record is deleted';
    END IF;
    
    -- Get safe fields for this table
    SELECT array_agg(field_name)
    INTO v_safe_fields
    FROM edit_delete_rules
    WHERE table_name = p_table_name AND is_safe_field = TRUE;
    
    RETURN json_build_object(
        'can_edit', v_can_edit,
        'can_delete', v_can_delete,
        'reason', v_reason,
        'safe_fields', v_safe_fields,
        'status', v_status
    );
END;
$function$
;

CREATE OR REPLACE FUNCTION public.mark_upstream_boundary_crossed(p_outbound_id integer)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_production_ids INTEGER[];
    v_batch_ids INTEGER[];
    v_blend_ids INTEGER[];
BEGIN
    -- Mark the outbound itself
    UPDATE sku_outbound
    SET boundary_crossed = TRUE,
        edited_by = 'System',
        edited_at = CURRENT_TIMESTAMP
    WHERE outbound_id = p_outbound_id;
    
    -- Get all production IDs from this outbound
    SELECT array_agg(DISTINCT production_id)
    INTO v_production_ids
    FROM sku_outbound_items soi
    JOIN sku_inventory si ON si.sku_id = soi.sku_id
    WHERE soi.outbound_id = p_outbound_id
        AND si.production_id IS NOT NULL;
    
    -- Mark SKU productions as boundary crossed
    IF v_production_ids IS NOT NULL THEN
        UPDATE sku_production
        SET boundary_crossed = TRUE,
            edited_by = 'System',
            edited_at = CURRENT_TIMESTAMP
        WHERE production_id = ANY(v_production_ids);
        
        -- Get all batch IDs used in these productions
        SELECT array_agg(DISTINCT source_id)
        INTO v_batch_ids
        FROM sku_oil_allocation
        WHERE production_id = ANY(v_production_ids)
            AND source_type = 'batch';
        
        -- Mark batches as boundary crossed
        IF v_batch_ids IS NOT NULL THEN
            UPDATE batch
            SET boundary_crossed = TRUE,
                edited_by = 'System',
                edited_at = CURRENT_TIMESTAMP
            WHERE batch_id = ANY(v_batch_ids);
        END IF;
        
        -- Get all blend IDs used
        SELECT array_agg(DISTINCT source_id)
        INTO v_blend_ids
        FROM sku_oil_allocation
        WHERE production_id = ANY(v_production_ids)
            AND source_type = 'blend';
        
        -- Mark blends as boundary crossed
        IF v_blend_ids IS NOT NULL THEN
            UPDATE blend_batches
            SET boundary_crossed = TRUE,
                edited_by = 'System',
                edited_at = CURRENT_TIMESTAMP
            WHERE blend_id = ANY(v_blend_ids);
        END IF;
    END IF;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.log_transaction_audit(p_table_name character varying, p_record_id integer, p_action character varying, p_changed_by character varying, p_old_values jsonb, p_new_values jsonb, p_reason text DEFAULT NULL::text)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_changed_fields TEXT[];
    v_key TEXT;
BEGIN
    -- Calculate changed fields
    IF p_old_values IS NOT NULL AND p_new_values IS NOT NULL THEN
        SELECT array_agg(key)
        INTO v_changed_fields
        FROM (
            SELECT key
            FROM jsonb_each(p_new_values)
            WHERE NOT EXISTS (
                SELECT 1 FROM jsonb_each(p_old_values) o
                WHERE o.key = jsonb_each.key
                AND o.value = jsonb_each.value
            )
        ) changed;
    END IF;
    
    INSERT INTO transaction_audit_log (
        table_name, record_id, action, changed_by,
        old_values, new_values, changed_fields, reason
    ) VALUES (
        p_table_name, p_record_id, p_action, p_changed_by,
        p_old_values, p_new_values, v_changed_fields, p_reason
    );
END;
$function$
;

-- ====SECTION====
-- VIEW cost_element_usage_stats
CREATE OR REPLACE VIEW public.cost_element_usage_stats AS  SELECT cem.element_id,
    cem.element_name,
    cem.category,
    cem.default_rate,
    count(DISTINCT bec.batch_id) AS times_used,
    avg(bec.rate_used) AS avg_rate_used,
    sum(bec.total_cost) AS total_cost_incurred,
    count(DISTINCT col.log_id) AS override_count
   FROM ((cost_elements_master cem
     LEFT JOIN batch_extended_costs bec ON ((cem.element_id = bec.element_id)))
     LEFT JOIN cost_override_log col ON ((cem.element_id = col.element_id)))
  WHERE (cem.is_active = true)
  GROUP BY cem.element_id, cem.element_name, cem.category, cem.default_rate;

-- VIEW purchase_details_view
CREATE OR REPLACE VIEW public.purchase_details_view AS  SELECT p.purchase_id,
    p.invoice_ref,
    p.purchase_date,
    s.supplier_name,
    p.transport_cost,
    p.loading_charges AS handling_charges,
    p.subtotal,
    p.total_gst_amount,
    p.total_cost,
    pi.item_id,
    m.material_name,
    m.unit,
    pi.quantity,
    pi.rate,
    pi.amount,
    pi.gst_rate,
    pi.gst_amount,
    pi.transport_charges AS item_transport,
    pi.handling_charges AS item_handling,
    pi.landed_cost_per_unit
   FROM (((purchases p
     LEFT JOIN suppliers s ON ((p.supplier_id = s.supplier_id)))
     JOIN purchase_items pi ON ((p.purchase_id = pi.purchase_id)))
     JOIN materials m ON ((pi.material_id = m.material_id)))
  ORDER BY p.purchase_date DESC, p.purchase_id, pi.item_id;

-- VIEW material_tags_view
CREATE OR REPLACE VIEW public.material_tags_view AS  SELECT m.material_id,
    m.material_name,
    m.category,
    m.unit,
    m.current_cost,
    s.supplier_name,
    string_agg((t.tag_name)::text, ', '::text ORDER BY (t.tag_name)::text) AS tags,
    array_agg(DISTINCT t.tag_name) AS tag_array
   FROM (((materials m
     LEFT JOIN suppliers s ON ((m.supplier_id = s.supplier_id)))
     LEFT JOIN material_tags mt ON ((m.material_id = mt.material_id)))
     LEFT JOIN tags t ON ((mt.tag_id = t.tag_id)))
  GROUP BY m.material_id, m.material_name, m.category, m.unit, m.current_cost, s.supplier_name;

-- VIEW inventory_by_tags
CREATE OR REPLACE VIEW public.inventory_by_tags AS  SELECT t.tag_name,
    t.tag_category,
    count(DISTINCT i.material_id) AS material_count,
    sum(i.closing_stock) AS total_quantity,
    sum((i.closing_stock * i.weighted_avg_cost)) AS total_value,
    string_agg(DISTINCT (m.unit)::text, ', '::text) AS units
   FROM (((inventory i
     JOIN materials m ON ((i.material_id = m.material_id)))
     JOIN material_tags mt ON ((m.material_id = mt.material_id)))
     JOIN tags t ON ((mt.tag_id = t.tag_id)))
  WHERE (i.closing_stock > (0)::numeric)
  GROUP BY t.tag_name, t.tag_category
  ORDER BY t.tag_category, t.tag_name;

-- VIEW v_current_sku_bom
CREATE OR REPLACE VIEW public.v_current_sku_bom AS  SELECT s.sku_id,
    s.sku_code,
    s.product_name,
    s.oil_type,
    s.package_size,
    b.bom_id,
    b.version_number,
    b.effective_from,
    bd.material_id,
    m.material_name,
    m.short_code,
    bd.material_category,
    bd.quantity_per_unit,
    bd.is_shared,
    bd.applicable_sizes,
    m.current_cost AS material_unit_cost,
    (bd.quantity_per_unit * m.current_cost) AS material_total_cost
   FROM (((sku_master s
     JOIN sku_bom_master b ON (((s.sku_id = b.sku_id) AND (b.is_current = true))))
     JOIN sku_bom_details bd ON ((b.bom_id = bd.bom_id)))
     JOIN materials m ON ((bd.material_id = m.material_id)))
  WHERE (s.is_active = true)
  ORDER BY s.sku_code, bd.material_category;

-- VIEW v_sku_production_summary
CREATE OR REPLACE VIEW public.v_sku_production_summary AS  SELECT p.production_id,
    p.production_code,
    p.traceable_code,
    p.production_date,
    p.packing_date,
    s.sku_code,
    s.product_name,
    s.oil_type,
    s.package_size,
    p.bottles_produced,
    p.total_oil_quantity,
    p.oil_cost_total,
    p.material_cost_total,
    p.labor_cost_total,
    p.total_production_cost,
    p.cost_per_bottle,
    p.production_status,
    p.operator_name,
    p.created_at
   FROM (sku_production p
     JOIN sku_master s ON ((p.sku_id = s.sku_id)))
  ORDER BY p.production_date DESC, p.production_id DESC;

-- VIEW v_sku_oil_traceability
CREATE OR REPLACE VIEW public.v_sku_oil_traceability AS  SELECT p.production_code,
    p.traceable_code AS sku_traceable_code,
    s.product_name,
    s.oil_type AS sku_oil_type,
    oa.source_type,
    oa.source_traceable_code AS oil_traceable_code,
    oa.quantity_allocated,
    oa.oil_cost_per_kg,
    oa.allocation_cost,
        CASE
            WHEN ((oa.source_type)::text = 'batch'::text) THEN b.oil_type
            WHEN ((oa.source_type)::text = 'blend'::text) THEN bl.blend_description
            ELSE NULL::character varying
        END AS oil_source_name,
        CASE
            WHEN ((oa.source_type)::text = 'batch'::text) THEN b.production_date
            WHEN ((oa.source_type)::text = 'blend'::text) THEN bl.blend_date
            ELSE NULL::integer
        END AS oil_production_date,
        CASE
            WHEN ((oa.source_type)::text = 'batch'::text) THEN b.batch_code
            WHEN ((oa.source_type)::text = 'blend'::text) THEN bl.blend_code
            ELSE NULL::character varying
        END AS source_code
   FROM ((((sku_oil_allocation oa
     JOIN sku_production p ON ((oa.production_id = p.production_id)))
     JOIN sku_master s ON ((p.sku_id = s.sku_id)))
     LEFT JOIN batch b ON ((((oa.source_type)::text = 'batch'::text) AND (oa.source_id = b.batch_id))))
     LEFT JOIN blend_batches bl ON ((((oa.source_type)::text = 'blend'::text) AND (oa.source_id = bl.blend_id))))
  ORDER BY p.production_date DESC, p.production_id, oa.allocation_id;

-- VIEW v_uom_transport_groups
CREATE OR REPLACE VIEW public.v_uom_transport_groups AS  SELECT uom_code,
    uom_name,
        CASE
            WHEN ((uom_category)::text = 'Weight'::text) THEN 'Weight'::text
            WHEN ((uom_category)::text = 'Volume'::text) THEN 'Litres'::text
            WHEN ((uom_category)::text = 'Count'::text) THEN 'Numbers'::text
            ELSE 'Other'::text
        END AS transport_group,
    display_order
   FROM uom_master
  WHERE (is_active = true)
  ORDER BY display_order;

-- VIEW purchase_dependencies
CREATE OR REPLACE VIEW public.purchase_dependencies AS  SELECT p.purchase_id,
    p.invoice_ref,
    p.traceable_code,
    p.status,
    p.boundary_crossed,
    count(DISTINCT b.batch_id) AS batch_count,
    bool_or(b.boundary_crossed) AS has_locked_batches
   FROM (purchases p
     LEFT JOIN batch b ON (((b.seed_purchase_code)::text = (p.traceable_code)::text)))
  WHERE ((p.status)::text = 'active'::text)
  GROUP BY p.purchase_id, p.invoice_ref, p.traceable_code, p.status, p.boundary_crossed;

-- VIEW batch_dependencies
CREATE OR REPLACE VIEW public.batch_dependencies AS  SELECT b.batch_id,
    b.batch_code,
    b.traceable_code,
    b.status,
    b.boundary_crossed,
    count(DISTINCT soa.allocation_id) AS sku_allocation_count,
    count(DISTINCT bbc.blend_id) AS blend_count,
    count(DISTINCT ocsa.allocation_id) AS cake_sale_count,
    (EXISTS ( SELECT 1
           FROM (sku_production sp
             JOIN sku_oil_allocation soa2 ON ((sp.production_id = soa2.production_id)))
          WHERE ((soa2.source_id = b.batch_id) AND ((soa2.source_type)::text = 'batch'::text) AND (sp.boundary_crossed = true)))) AS has_locked_sku
   FROM (((batch b
     LEFT JOIN sku_oil_allocation soa ON (((soa.source_id = b.batch_id) AND ((soa.source_type)::text = 'batch'::text))))
     LEFT JOIN blend_batch_components bbc ON ((bbc.source_batch_id = b.batch_id)))
     LEFT JOIN oil_cake_sale_allocations ocsa ON ((ocsa.batch_id = b.batch_id)))
  WHERE ((b.status)::text = 'active'::text)
  GROUP BY b.batch_id, b.batch_code, b.traceable_code, b.status, b.boundary_crossed;

-- VIEW v_sku_current_mrp
CREATE OR REPLACE VIEW public.v_sku_current_mrp AS  SELECT s.sku_id,
    s.sku_code,
    s.product_name,
    s.oil_type,
    s.package_size,
    s.mrp_current,
    s.shelf_life_months,
    h.mrp_amount AS latest_mrp_from_history,
    h.effective_from,
    h.changed_by,
    h.change_reason,
    s.is_active
   FROM (sku_master s
     LEFT JOIN sku_mrp_history h ON (((s.sku_id = h.sku_id) AND (h.is_current = true))))
  WHERE (s.is_active = true);

-- VIEW v_sku_expiry_status
CREATE OR REPLACE VIEW public.v_sku_expiry_status AS  SELECT et.tracking_id,
    et.production_id,
    p.production_code,
    p.traceable_code,
    s.sku_code,
    s.product_name,
    s.package_size,
    et.production_date,
    et.expiry_date,
    et.quantity_produced,
    et.quantity_remaining,
    et.status,
    get_days_to_expiry(et.expiry_date) AS days_to_expiry,
    get_expiry_status(et.expiry_date) AS urgency_level
   FROM ((sku_expiry_tracking et
     JOIN sku_production p ON ((et.production_id = p.production_id)))
     JOIN sku_master s ON ((et.sku_id = s.sku_id)))
  WHERE (et.quantity_remaining > (0)::numeric)
  ORDER BY et.expiry_date;

-- VIEW v_sku_production_summary_enhanced
CREATE OR REPLACE VIEW public.v_sku_production_summary_enhanced AS  SELECT p.production_id,
    p.production_code,
    p.traceable_code,
    p.production_date,
    p.packing_date,
    p.expiry_date,
    p.mrp_at_production,
    s.sku_code,
    s.product_name,
    s.oil_type,
    s.package_size,
    s.shelf_life_months,
    s.mrp_current AS current_mrp,
    p.bottles_planned,
    p.bottles_produced,
    p.total_oil_quantity,
    p.oil_cost_total,
    p.material_cost_total,
    p.labor_cost_total,
    p.total_production_cost,
    p.cost_per_bottle,
    p.operator_name,
    p.shift_number,
    p.created_at,
    get_days_to_expiry(p.expiry_date) AS days_to_expiry,
    get_expiry_status(p.expiry_date) AS expiry_status
   FROM (sku_production p
     JOIN sku_master s ON ((p.sku_id = s.sku_id)))
  ORDER BY p.production_date DESC;

-- VIEW sku_production_dependencies
CREATE OR REPLACE VIEW public.sku_production_dependencies AS  SELECT sp.production_id,
    sp.production_code,
    sp.traceable_code,
    sp.status,
    sp.boundary_crossed,
    count(DISTINCT soi.item_id) AS outbound_items_count,
    bool_or(so.boundary_crossed) AS has_invoiced_shipments
   FROM (((sku_production sp
     LEFT JOIN sku_inventory si ON ((si.production_id = sp.production_id)))
     LEFT JOIN sku_outbound_items soi ON ((soi.sku_id = sp.sku_id)))
     LEFT JOIN sku_outbound so ON ((so.outbound_id = soi.outbound_id)))
  WHERE ((sp.status)::text = 'active'::text)
  GROUP BY sp.production_id, sp.production_code, sp.traceable_code, sp.status, sp.boundary_crossed;

-- VIEW outbound_summary
CREATE OR REPLACE VIEW public.outbound_summary AS  SELECT o.outbound_id,
    o.outbound_code,
    o.outbound_date,
    o.transaction_type,
    fl.location_name AS from_location,
        CASE
            WHEN ((o.transaction_type)::text = 'transfer'::text) THEN tl.location_name
            WHEN (((o.transaction_type)::text = 'sales'::text) AND (o.ship_to_location_id IS NOT NULL)) THEN ((((c.customer_name)::text || ' - '::text) || (stl.location_name)::text))::character varying
            WHEN ((o.transaction_type)::text = 'sales'::text) THEN c.customer_name
            ELSE NULL::character varying
        END AS destination,
    count(DISTINCT oi.sku_id) AS sku_count,
    sum(oi.quantity_shipped) AS total_units,
    sum(oi.line_total) AS total_value,
    o.transport_cost,
    o.status,
    o.created_at
   FROM (((((sku_outbound o
     JOIN locations_master fl ON ((o.from_location_id = fl.location_id)))
     LEFT JOIN locations_master tl ON ((o.to_location_id = tl.location_id)))
     LEFT JOIN customers c ON ((o.customer_id = c.customer_id)))
     LEFT JOIN customer_ship_to_locations stl ON ((o.ship_to_location_id = stl.ship_to_id)))
     LEFT JOIN sku_outbound_items oi ON ((o.outbound_id = oi.outbound_id)))
  GROUP BY o.outbound_id, o.outbound_code, o.outbound_date, o.transaction_type, fl.location_name, tl.location_name, c.customer_name, stl.location_name, o.transport_cost, o.status, o.created_at, o.ship_to_location_id
  ORDER BY o.outbound_date DESC;

-- VIEW sales_by_ship_to_location
CREATE OR REPLACE VIEW public.sales_by_ship_to_location AS  SELECT c.customer_name,
    stl.location_name AS ship_to_location,
    s.sku_code,
    s.product_name,
    sum(oi.quantity_shipped) AS total_quantity,
    sum(oi.line_total) AS total_value,
    count(DISTINCT o.outbound_id) AS shipment_count
   FROM ((((sku_outbound o
     JOIN customers c ON ((o.customer_id = c.customer_id)))
     JOIN customer_ship_to_locations stl ON ((o.ship_to_location_id = stl.ship_to_id)))
     JOIN sku_outbound_items oi ON ((o.outbound_id = oi.outbound_id)))
     JOIN sku_master s ON ((oi.sku_id = s.sku_id)))
  WHERE (((o.transaction_type)::text = 'sales'::text) AND ((o.status)::text <> 'cancelled'::text))
  GROUP BY c.customer_name, stl.location_name, s.sku_code, s.product_name
  ORDER BY c.customer_name, stl.location_name, s.sku_code;

-- VIEW sku_batch_traceability
CREATE OR REPLACE VIEW public.sku_batch_traceability AS  WITH allocation_details AS (
         SELECT o.outbound_id,
            o.outbound_code,
            o.outbound_date,
            o.transaction_type,
            fl.location_name AS from_location,
            tl.location_name AS to_location,
            c.customer_name,
            stl.location_name AS ship_to_location,
            oi.sku_id,
            s.sku_code,
            s.product_name,
            jsonb_array_elements((oi.allocation_data -> 'allocations'::text)) AS allocation
           FROM ((((((sku_outbound o
             JOIN locations_master fl ON ((o.from_location_id = fl.location_id)))
             LEFT JOIN locations_master tl ON ((o.to_location_id = tl.location_id)))
             LEFT JOIN customers c ON ((o.customer_id = c.customer_id)))
             LEFT JOIN customer_ship_to_locations stl ON ((o.ship_to_location_id = stl.ship_to_id)))
             JOIN sku_outbound_items oi ON ((o.outbound_id = oi.outbound_id)))
             JOIN sku_master s ON ((oi.sku_id = s.sku_id)))
          WHERE ((o.status)::text <> 'cancelled'::text)
        )
 SELECT outbound_code,
    outbound_date,
    transaction_type,
    from_location,
        CASE
            WHEN ((transaction_type)::text = 'transfer'::text) THEN to_location
            WHEN (((transaction_type)::text = 'sales'::text) AND (ship_to_location IS NOT NULL)) THEN ((((customer_name)::text || ' - '::text) || (ship_to_location)::text))::character varying
            ELSE COALESCE(to_location, customer_name)
        END AS destination,
    sku_code,
    product_name,
    (allocation ->> 'sku_traceable_code'::text) AS sku_production_code,
    ((allocation ->> 'quantity'::text))::integer AS quantity,
    (allocation ->> 'expiry_date'::text) AS expiry_date,
    ((allocation ->> 'mrp'::text))::numeric AS mrp,
    ((allocation ->> 'production_cost'::text))::numeric AS production_cost
   FROM allocation_details
  ORDER BY outbound_date DESC;

-- VIEW batch_summary
CREATE OR REPLACE VIEW public.batch_summary AS  SELECT b.batch_id,
    b.batch_code,
    b.oil_type,
    b.production_date,
    b.seed_quantity_after_drying,
    b.oil_yield,
    b.oil_yield_percent,
    b.oil_cake_yield,
    b.oil_cake_yield_percent,
    b.sludge_yield,
    b.total_production_cost,
    b.net_oil_cost,
    b.oil_cost_per_kg,
    b.cake_estimated_rate,
    b.sludge_estimated_rate,
    COALESCE(oci.quantity_remaining, b.oil_cake_yield) AS cake_stock_remaining
   FROM (batch b
     LEFT JOIN oil_cake_inventory oci ON ((b.batch_id = oci.batch_id)));

-- VIEW batch_cost_summary
CREATE OR REPLACE VIEW public.batch_cost_summary AS  SELECT b.batch_id,
    b.batch_code,
    b.oil_type,
    b.production_date,
    b.oil_yield,
    b.total_production_cost AS original_cost,
    COALESCE(sum(bec.total_cost), (0)::numeric) AS extended_costs,
    (b.total_production_cost + COALESCE(sum(bec.total_cost), (0)::numeric)) AS total_cost_with_extended,
    b.net_oil_cost,
    b.oil_cost_per_kg,
    count(DISTINCT btt.tracking_id) AS time_tracking_entries,
    max(btt.total_hours) AS total_tracked_hours
   FROM ((batch b
     LEFT JOIN batch_extended_costs bec ON (((b.batch_id = bec.batch_id) AND (bec.is_applied = true))))
     LEFT JOIN batch_time_tracking btt ON ((b.batch_id = btt.batch_id)))
  GROUP BY b.batch_id, b.batch_code, b.oil_type, b.production_date, b.oil_yield, b.total_production_cost, b.net_oil_cost, b.oil_cost_per_kg;

-- VIEW v_active_suppliers
CREATE OR REPLACE VIEW public.v_active_suppliers AS  SELECT s.supplier_id,
    s.supplier_name,
    s.contact_person,
    s.phone,
    s.email,
    s.gst_number,
    s.short_code,
    s.is_active,
    count(DISTINCT m.material_id) FILTER (WHERE (m.is_active = true)) AS active_material_count,
    s.created_at,
    s.updated_at
   FROM (suppliers s
     LEFT JOIN materials m ON ((s.supplier_id = m.supplier_id)))
  WHERE (s.is_active = true)
  GROUP BY s.supplier_id;

-- VIEW v_active_materials
CREATE OR REPLACE VIEW public.v_active_materials AS  SELECT m.material_id,
    m.material_name,
    m.category,
    m.unit,
    m.current_cost,
    m.gst_rate,
    m.density,
    m.last_updated,
    m.notes,
    m.supplier_id,
    m.short_code,
    m.material_type,
    m.is_active,
    m.created_at,
    m.updated_at,
    s.supplier_name,
    s.short_code AS supplier_short_code
   FROM (materials m
     LEFT JOIN suppliers s ON ((m.supplier_id = s.supplier_id)))
  WHERE (m.is_active = true);

-- VIEW v_writeoff_impact_current
CREATE OR REPLACE VIEW public.v_writeoff_impact_current AS  SELECT tracking_id,
    calculation_date,
    to_char(('1970-01-01'::date + ((calculation_date)::double precision * '1 day'::interval)), 'DD-MM-YYYY'::text) AS calculation_date_display,
    total_writeoffs_value,
    total_oil_produced_kg,
    impact_per_kg,
    writeoff_percentage,
    created_at
   FROM writeoff_impact_tracking wit
  WHERE (tracking_id = ( SELECT max(writeoff_impact_tracking.tracking_id) AS max
           FROM writeoff_impact_tracking));

-- VIEW v_writeoff_trends
CREATE OR REPLACE VIEW public.v_writeoff_trends AS  SELECT month_year,
    to_char((to_date((month_year)::text, 'YYYYMM'::text))::timestamp with time zone, 'Mon YYYY'::text) AS month_display,
    month_writeoffs,
    month_oil_production,
    month_impact_per_kg,
    cumulative_impact_per_kg,
    month_writeoff_count,
    top_writeoff_reason,
    top_reason_value,
    lag(month_writeoffs, 1) OVER (ORDER BY month_year) AS prev_month_writeoffs,
        CASE
            WHEN (lag(month_writeoffs, 1) OVER (ORDER BY month_year) > (0)::numeric) THEN round((((month_writeoffs - lag(month_writeoffs, 1) OVER (ORDER BY month_year)) / lag(month_writeoffs, 1) OVER (ORDER BY month_year)) * (100)::numeric), 2)
            ELSE (0)::numeric
        END AS month_change_percent
   FROM writeoff_monthly_summary wms
  WHERE ((month_year)::numeric >= ((EXTRACT(year FROM (CURRENT_DATE - '11 mons'::interval)) * (100)::numeric) + EXTRACT(month FROM (CURRENT_DATE - '11 mons'::interval))))
  ORDER BY month_year DESC;

-- VIEW v_writeoff_details
CREATE OR REPLACE VIEW public.v_writeoff_details AS  SELECT mw.writeoff_id,
    mw.writeoff_date,
    to_char(('1970-01-01'::date + ((mw.writeoff_date)::double precision * '1 day'::interval)), 'DD-MM-YYYY'::text) AS writeoff_date_display,
    mw.material_id,
    m.material_name,
    m.category AS material_category,
    m.unit,
    mw.quantity,
    mw.weighted_avg_cost,
    mw.total_cost,
    mw.scrap_value,
    mw.net_loss,
    mw.reason_code,
    wr.reason_description,
    wr.category AS reason_category,
        CASE wr.category
            WHEN 'Damage'::text THEN 'damage_writeoffs'::text
            WHEN 'Expiry'::text THEN 'expiry_writeoffs'::text
            WHEN 'Quality'::text THEN 'quality_writeoffs'::text
            WHEN 'Process Loss'::text THEN 'process_loss_writeoffs'::text
            WHEN 'Other'::text THEN 'other_writeoffs'::text
            ELSE 'other_writeoffs'::text
        END AS tracking_column,
    mw.reference_type,
    mw.reference_id,
    mw.notes,
    mw.created_by,
    mw.created_at,
    ((CURRENT_DATE)::timestamp without time zone - ('1970-01-01'::date + ((mw.writeoff_date)::double precision * '1 day'::interval))) AS days_since_writeoff
   FROM ((material_writeoffs mw
     LEFT JOIN materials m ON ((mw.material_id = m.material_id)))
     LEFT JOIN writeoff_reasons wr ON (((mw.reason_code)::text = (wr.reason_code)::text)))
  ORDER BY mw.writeoff_date DESC, mw.writeoff_id DESC;

-- VIEW v_materials_at_risk
CREATE OR REPLACE VIEW public.v_materials_at_risk AS  SELECT 'Materials approaching expiry tracking will be added when expiry dates are tracked in inventory'::text AS note;

-- VIEW v_cost_elements_by_activity
CREATE OR REPLACE VIEW public.v_cost_elements_by_activity AS  SELECT element_id,
    element_name,
    category,
    activity,
    module_specific,
    unit_type,
    default_rate,
    calculation_method,
    is_optional,
    applicable_to,
    display_order,
    is_active,
        CASE
            WHEN ((activity)::text = 'Drying'::text) THEN 1
            WHEN ((activity)::text = 'Crushing'::text) THEN 2
            WHEN ((activity)::text = 'Filtering'::text) THEN 3
            WHEN ((activity)::text = 'Blending'::text) THEN 4
            WHEN ((activity)::text = 'Quality'::text) THEN 5
            WHEN ((activity)::text = 'Transport'::text) THEN 6
            WHEN ((activity)::text = 'Common'::text) THEN 7
            WHEN ((activity)::text = 'Maintenance'::text) THEN 8
            ELSE 9
        END AS activity_order
   FROM cost_elements_master cem
  WHERE (is_active = true)
  ORDER BY
        CASE
            WHEN ((activity)::text = 'Drying'::text) THEN 1
            WHEN ((activity)::text = 'Crushing'::text) THEN 2
            WHEN ((activity)::text = 'Filtering'::text) THEN 3
            WHEN ((activity)::text = 'Blending'::text) THEN 4
            WHEN ((activity)::text = 'Quality'::text) THEN 5
            WHEN ((activity)::text = 'Transport'::text) THEN 6
            WHEN ((activity)::text = 'Common'::text) THEN 7
            WHEN ((activity)::text = 'Maintenance'::text) THEN 8
            ELSE 9
        END, display_order, category, element_name;

-- VIEW stock_by_location
CREATE OR REPLACE VIEW public.stock_by_location AS  SELECT l.location_id,
    l.location_name,
    l.location_type,
    l.ownership,
    s.sku_id,
    s.sku_code,
    s.product_name,
    s.package_size,
    si.quantity_available,
    si.quantity_allocated,
    si.last_updated
   FROM ((sku_inventory si
     JOIN locations_master l ON ((si.location_id = l.location_id)))
     JOIN sku_master s ON ((si.sku_id = s.sku_id)))
  WHERE (((l.ownership)::text = 'own'::text) AND (si.quantity_available > (0)::numeric))
  ORDER BY l.location_name, s.sku_code;

-- VIEW available_oil_types
CREATE OR REPLACE VIEW public.available_oil_types AS  SELECT DISTINCT oil_type
   FROM subcategories_master
  WHERE ((oil_type IS NOT NULL) AND (is_active = true))
  ORDER BY oil_type;

-- VIEW writeoff_dependencies
CREATE OR REPLACE VIEW public.writeoff_dependencies AS  SELECT writeoff_id,
    writeoff_date,
    reference_type,
    reference_id,
    status,
    boundary_crossed,
        CASE
            WHEN ((reference_type)::text = 'oil_cake'::text) THEN (EXISTS ( SELECT 1
               FROM oil_cake_sale_allocations ocsa
              WHERE (ocsa.batch_id = w.reference_id)))
            WHEN ((reference_type)::text = 'sku'::text) THEN (EXISTS ( SELECT 1
               FROM (sku_outbound_items soi
                 JOIN sku_inventory si ON ((si.sku_id = soi.sku_id)))
              WHERE (si.inventory_id = w.reference_id)))
            ELSE false
        END AS has_downstream_impact
   FROM material_writeoffs w
  WHERE ((status)::text = 'active'::text);

-- ====SECTION====
CREATE TRIGGER calculate_variance_trigger BEFORE INSERT OR UPDATE ON public.sku_material_consumption FOR EACH ROW EXECUTE FUNCTION calculate_variance();
CREATE TRIGGER trg_mrp_history_update BEFORE UPDATE ON public.sku_master FOR EACH ROW EXECUTE FUNCTION update_mrp_history();
CREATE TRIGGER update_materials_updated_at BEFORE UPDATE ON public.materials FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_suppliers_updated_at BEFORE UPDATE ON public.suppliers FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_tags_updated_at BEFORE UPDATE ON public.tags FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_writeoff_reasons_updated_at BEFORE UPDATE ON public.writeoff_reasons FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_cost_elements_updated_at BEFORE UPDATE ON public.cost_elements_master FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_package_sizes_updated_at BEFORE UPDATE ON public.package_sizes_master FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER check_batch_dates BEFORE INSERT OR UPDATE ON public.batch FOR EACH ROW EXECUTE FUNCTION validate_batch_dates();