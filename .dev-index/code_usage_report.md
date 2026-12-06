# Code-Table Usage Report

Generated: 2026-12-06 01:18:45.421966

## Summary
- Tables found in code: 508
- Backend files scanned: 51
- Frontend files scanned: 49

## Table Usage by Module

### app
Tables used: allow_headers, batch, batches, completed_with_errors, customers, datetime, db_utils, endpoints, errors, expose_headers, features, flask, flask_cors, global, json_sort_keys, locations, locations_master, masters, materials, methods, modules, options, origins, outbounds, productions, purchases, r, sales, sequence_sync_status, sku_master, sku_outbound, sku_production, skus, statistics, status, success, suppliers, supports_credentials, system_configuration, total_modules, transaction_management, transactions, utils

### auth
Tables used: app_users, flask, options, puvi, success

### batch_production
Tables used: batch, batch_extended_costs, batches, cost_details, cost_elements, cost_elements_master, db_utils, decimal, dedicated, drying_loss, existing, extended_costs, flask, frontend, inventory, last_batch_rates, material, materials, multiple, notes, oil_cake_inventory, oil_cake_rate_master, oil_cake_sales, oil_types, production_date, purchase_items, purchases, rate_master, rates, recent, seeds, sku, sku_master, subcategories, subcategories_master, success, the, time, total_batches, utils

### blending
Tables used: available_types, batches, blend_batch_components, blend_batches, blends, categories_master, components, database, datetime, db_utils, decimal, flask, grouped_batches, inventory, it, materials, mixed_oil_types, oil_types, outsourced, purchases, source, subcategories_master, subcategory_name, success, the, total_blends, utils

### config
Tables used: settings

### conftest
Tables used: a, app, json_populate_recordset, migrations, pathlib, public, s, tests, the

### corrections
Tables used: blend_batches, correction_categories, correction_edit_window_hours, datetime, fictitious, gst_return_filings, its, material_writeoffs, oil_cake_sales, public, purchase_items, purchases, record_status, replaces, reversal_id, system_configuration, the, transaction_audit_log

### cost_flow
Tables used: batch, blend_batch_components, blend_batches, cost_corrections, decimal, every, inventory, its, sku_oil_allocation, sku_production, stock_lot_balances, stock_movements, the, utils

### cost_management
Tables used: actual_hours, batch, batch_extended_costs, batch_time_tracking, batches_with_warnings, billed_hours, cost, cost_element_rate_history, cost_element_usage_stats, cost_elements, cost_elements_master, cost_override_log, costs, database, datetime, days, db_utils, decimal, existing, extended_costs, flask, has_warnings, hours, notes, parameters, report_period_days, rounded_hours, saved_costs, success, the, time_costs, total_batches_with_warnings, total_costs, total_elements, total_extended_costs, total_hours, total_overrides, total_uses, usage_stats, utils, warnings, your

### customers
Tables used: address, an, args, customer_ship_to_locations, customers, db_utils, errors, flask, operation, query, ship_to_locations, sku_outbound, success, total_transactions, utils

### date_utils
Tables used: a, datetime, html, various

### db_utils
Tables used: batch, batch_cost_details, batch_extended_costs, batch_time_tracking, blend_batch_components, blend_batches, bom_category_mapping, categories_master, config, cost_element_rate_history, cost_elements_master, cost_override_log, errors, fixed_sequences, inventory, masters_audit_log, material_writeoffs, materials, oil_cake_inventory, oil_cake_sale_allocations, oil_cake_sales, opening_balances, package_sizes_master, production_units, products, purchase_items, purchases, recipes, sku_bom_details, sku_bom_master, sku_cost_overrides, sku_expiry_tracking, sku_inventory, sku_master, sku_material_consumption, sku_mrp_history, sku_oil_allocation, sku_production, subcategories_master, suppliers, system_configuration, tags, the, uom_master, year_end_closing, yield_ranges

### expiry_utils
Tables used: allocations, current_date, datetime, dateutil, decimal, existing, expiry, location, locations_master, new_location_id, production, records, sku_expiry_tracking, sku_inventory, sku_master, sku_production, success, this, update_query, utils

### invariants
Tables used: decimal, inventory, purchase_items, purchases

### inventory_utils
Tables used: datetime, decimal, existing, inventory

### locations
Tables used: address, an, args, capabilities, customers, db_utils, decimal, dependencies, details, errors, flask, has_dependencies, location, locations, locations_master, notes, operation, outbound_transactions, ownership, query, sku_expiry_tracking, sku_inventory, sku_outbound, success, utils

### masters_common
Tables used: address, batch_extended_costs, bom_category_mapping, categories, categories_master, cost_elements, cost_elements_master, cost_override_log, database, datetime, db_utils, decimal, decimal_places, dependencies, fields, has_dependencies, keywords, litres, masters_audit_log, material_categories, material_tags, material_writeoffs, materials, notes, numbers, options, package_sizes_master, purchase_items, purchases, query, readonly_fields, special_validations, static, subcategories, subcategories_master, suppliers, tags, total_dependent_records, uom_master, writeoff_reasons

### masters_crud
Tables used: an, audit, batch, batch_activities, batch_extended_costs, blend_batches, categories, categories_master, configuration_status, configured_materials, cost_element_activities, cost_element_categories, cost_element_rate_history, cost_element_unit_types, cost_elements, cost_elements_master, csv, database, datetime, days, db_utils, decimal, decimal_places, dependencies, errors, failed_updates, fields, flask, gst_status, has_dependencies, high_confidence_suggestions, if, in, include_dependencies, inventory, issues, last_updated, low_confidence_suggestions, mapped_materials, master_types, masters_common, material, materials, medium_confidence_suggestions, missing_activities, missing_costs, modules, oil_products, oil_subcategory, oil_to_product, options, orphaned_oil_types, package_sizes_master, pages, parameters, product, products, query, rate, rates, recommendations, record, records, report_period_days, request, required_elements, results, sales, search_fields, searchable_fields, seed_configurations, seed_to_oil, seed_varieties, seeds, sku_master, statistics, status, subcategories, subcategories_master, subcategory, subcategory_code, success, suggestions, the, total_elements, total_issues, total_materials, total_oil_products, total_seed_varieties, total_skus, total_uses, unmapped_oil_products, unmapped_seed_varieties, updates, usage_stats, utils, validation_issues, with, yes

### material_sales
Tables used: age_days, allocations, batch, batches, byproduct_types, cake_details, db_utils, decimal, flask, gunny_bags, inventory, inventory_items, material_sales, net, nos, notes, oil_cake_inventory, oil_cake_sale_allocations, oil_cake_sales, oil_types, oldest_stock_days, sales, sludge_details, success, total_cost_adjustments, total_sales, unique_buyers, utils

### material_writeoff
Tables used: actual, age_days, alerts, batch, batches, bottles, byproduct_writeoffs, byproducts, categories, categories_master, database, db_utils, finished_products, flask, impact, inventory, inventory_items, items, material_writeoffs, materials, monthly, net_loss, notes, oil, oil_cake_inventory, oil_types, oldest_stock_days, reasons, recent_writeoffs, remaining, sku, sku_inventory, sku_master, sku_production, success, top_reasons, total_loss, total_net_loss, total_writeoffs, trends, unique_materials, unique_reasons, utils, writeoff_impact_tracking, writeoff_monthly_summary, writeoff_reasons, writeoffs

### opening_balance
Tables used: allow_backdated_entries, batch, batches, configurations, csv, datetime, db_utils, decimal, entries, error_details, errors, existing, flask, has_transactions, inventory, masters_audit_log, material_writeoffs, materials, notes, opening, opening_balances, purchases, request, serial_number_tracking, set, statistics, status, success, suppliers, system, system_configuration, total_entries, transaction_counts, utils, writeoffs, year_end_closing

### package_sizes
Tables used: cost, cost_elements_master, datetime, db_utils, decimal, display, existing, flask, in, options, package, package_sizes, package_sizes_master, query, size_in_liters, sku_master, success, updates, validation

### purchase
Tables used: categories_master, db_utils, decimal, first, flask, handling_charges, inventory, inventory_utils, items, material_name, material_tags, materials, purchase_items, purchases, seeds, subcategories_master, subcategory, success, suppliers, tags, total_purchases, traceable_codes, transport_charges, unique_materials, unique_suppliers, utils

### purchase_corrections
Tables used: a, action, batch, blend_batch_components, blend_batches, categories, correction_categories, cost_corrections, datetime, db_utils, decimal, dependants, either, flask, handling_charges, inventory, it, items, loading_charges, materials, modules, purchase_corrections, purchase_items, purchases, record_status, shortfalls, sku_oil_allocation, sku_production, stock_lot_balances, success, suppliers, the, their, this, transaction_audit_log, transport_charges, utils, yes

### sku_management
Tables used: an, completed, datetime, db_utils, decimal, dependencies, errors, flask, for, in, is, masters_audit_log, package, packaged, pages, production_stats, productions, query, recommendations, shelf_life_months, sku_bom_details, sku_bom_master, sku_master, sku_mrp_history, sku_production, skus, success, total_bottles, total_productions, utils, weight, weight_updates

### sku_outbound
Tables used: activecustomers, allocations, available, available_batches, base, cancelled, categories_master, costs, customer_ship_to_locations, customers, datetime, db_utils, decimal, delivery_location_type, expiry, expiry_status, first, flask, gst, inclusive, items, location, locations, locations_master, logistics_costs, margin_analysis, movements, notes, outbounds, parameters, pendingdeliveries, quantity_needed, reference_documents, remaining, sales, set, ship_to_locations, sku, sku_details, sku_expiry_tracking, sku_inventory, sku_master, sku_outbound, sku_outbound_items, sku_production, source, stats, status, subcategories_master, success, total_units, totalsales, totaltransfers, tracking, transaction_type, utils

### sku_production
Tables used: above, allocations, batch, batches, blend_batch_components, blend_batches, categories, cost_elements_master, costcapture, created_at, current_date, database, datetime, days, db_utils, decimal, expiry_details, expiry_status, expiry_tracking_status, flask, from_history, frontend, items, locations_master, material_requirements, materials, mrp_history, notes, oil, oil_allocations, oil_sources, package_sizes_master, packing_costs, product_details, production_details, productions, purchases, same, set, shelf_life_months, sku_bom_details, sku_bom_master, sku_cost_overrides, sku_expiry_tracking, sku_inventory, sku_master, sku_material_consumption, sku_mrp_history, sku_oil_allocation, sku_production, status, stock_movements, success, suppliers, the, traceability, utils

### stock_ledger
Tables used: batch, blend_batches, db_utils, decimal, flask, inventory, kept, ledger, materials, mismatches, oils, overdrawn_lots, purchase_items, purchases, sku_master, sku_production, stock_lot_balances, stock_movements, success, the, used_in_packing, uses, utils, with_uses

### stock_moves
Tables used: batch, blend_batch_components, blend_batches, coalesce, decimal, inventory, material, materials, newest, pool, shortfalls, stock_lot_balances, stock_movements, success, the

### system_config
Tables used: available_oil_types, bom_categories, bom_category_mapping, bottle_types, bottles, caps, categories, cost_elements, cost_elements_master, database, db_utils, density_values, flask, gst_rates, keywords, labels, labor_rates, material_categories, materials, oil_types, package_sizes, rates, reasons, sku, sku_master, success, suppliers, units, uom, uom_master, values, writeoff_reasons

### test_auto_deductions
Tables used: allocations, at, batch, batches, blend_batches, components, cost_details, decimal, inventory, items, materials, modules, oil_allocations, oils, shortfalls, sku_inventory, sku_production, stock_lot_balances, stock_movements, success

### test_correction_rules
Tables used: datetime, gst_return_filings, purchase_items, purchases, record_status, replaces, system_configuration, transaction_audit_log, utils

### test_corrections
Tables used: materials, purchases, record_status, replaces, utils

### test_invariants
Tables used: decimal, invariants, inventory, items, materials, success, suppliers, the

### test_live_rows_only
Tables used: datetime, purchases, statistics, total_purchases, utils

### test_purchase_corrections
Tables used: batch, cost_corrections, datetime, decimal, fictitious, gst_return_filings, invariants, inventory, items, materials, modules, purchase_items, purchases, record_status, success, suppliers, the, utils

### test_sign_in_and_roles
Tables used: app_users, boss, correction_categories, fictitious, inventory, items, materials, purchases, suppliers, transaction_audit_log, utils

### test_smoke
Tables used: app, success

### test_stock_ledger_and_cost_flow
Tables used: allocations, assert, batch, blend_batch_components, blend_batches, blends, cost_corrections, datetime, decimal, invariants, inventory, items, materials, mismatches, modules, oils, overdrawn_lots, purchase_items, purchases, sales, sku_oil_allocation, sku_outbound, sku_outbound_items, sku_production, stock_lot_balances, success, suppliers, traceable_codes, uses, utils

### tm_configs
Tables used: allocation_id, allocations, batch, batch_extended_costs, blend_batch_components, blend_batches, cascade_fields, component_id, components, cost_override_log, datetime, delivery_notes, drying_loss, edit_status, handling_charges, immutable_allocation_fields, immutable_component_fields, immutable_fields, immutable_item_fields, item_id, items, list_fields, loading_charges, material_writeoffs, mrp, net_loss, notes, oil_cake_sale_allocations, oil_cake_sales, oil_used_liters, outbound_id, outbound_item_id, packing_loss, payment_notes, payment_status, payment_terms, purchase_items, purchases, remarks, safe_fields, sku_oil_allocation, sku_outbound_items, status, tracking_id, transport_charges, transport_details, writeoff_id

### tm_input_operations
Tables used: adjustable_fields, adjustment_options, adjustments, batch, bottles, check_purchase_dependencies, closed, correction_options, correction_status, database, datetime, db_utils, decimal, dependency_details, errors, field_edit_rules, flask, has_dependencies, inventory, issues, item_validations, items, loading_charges, material_writeoffs, materials, net_loss, notes, previous, purchase_items, purchase_return_items, purchase_returns, purchases, query, reasons, replaces, request, return_history, returns, reversal_status, reversals, sku_inventory, sku_master, status, success, suppliers, the, transaction_adjustments, transaction_audit_log, updated_fields, utils, warnings, writeoff_adjustments, writeoffs

### tm_main
Tables used: adjustments, batches, blend_batches, blends, cascade_fields, correction_capabilities, correction_methods, correction_options, corrections, datetime, db_utils, features, flask, has_items, immutable_fields, items, list_fields, material_writeoffs, modules, new_values, oil_cake_sales, old_values, operation, outbounds, permissions, productions, purchase_returns, purchases, records, request, reversal_status, reversals, safe_fields, sales, statistics, status, success, suggestions, supports_adjustments, supports_returns, supports_reversals, transaction, transaction_audit_log, writeoffs

### tm_output_operations
Tables used: allocations, batch, batch_ids, blend_batches, blend_ids, changes, check_oil_cake_sale_dependencies, check_outbound_dependencies, check_sku_production_dependencies, customers, datetime, db_utils, decimal, dependencies, edit_status, editable_fields, expiry, flask, has_dependencies, if, invoice_exists, items, list_oil_cake_sales_with_status, list_outbounds_with_status, list_sku_productions_with_status, locations_master, materials, notes, oil, oil_allocations, oil_cake_inventory, oil_cake_sale_allocations, oil_cake_sales, outbound, outbound_items, outbounds, permissions, productions, purchase_ids, purchases, query, sales, sku, sku_expiry_tracking, sku_inventory, sku_master, sku_material_consumption, sku_oil_allocation, sku_outbound, sku_outbound_items, sku_production, status, success, traceable_code, transaction_audit_log, utils

### tm_production_operations
Tables used: batch, batch_extended_costs, batches, blend, blend_batch_components, blend_batches, blend_components, blends, cake_sales, cascade_fields, changes, check_batch_dependencies, check_blend_dependencies, component_id, components, cost_elements_master, datetime, db_utils, decimal, dependencies, drying_loss, edit_status, editable_fields, existing, extended_costs, flask, has_dependencies, if, immutable_component_fields, immutable_fields, inventory, list_batches_with_status, list_blends_with_status, materials, notes, oil, oil_cake_inventory, oil_cake_sale_allocations, permissions, quantity_or_hours, query, remarks, safe_fields, sku_allocations, sku_oil_allocation, source_type, status, success, the, transaction_audit_log, utils

### traceability
Tables used: any, april, batch, codes, cos, database, date, datetime, existing, gns, materials, mus, production_units, same, seed, seed_batch_tracking, serial_number_tracking, ses, set, source, supplier, suppliers, the, this, user

### users
Tables used: app_users, db_utils, flask, roles, success, users, utils

### validation
Tables used: decimal, javascript

### writeoff_analytics
Tables used: alerts, batch, batch_details, calculate_writeoff_impact, current, db_utils, decimal, flask, impact, material_details, material_writeoffs, materials, month_writeoffs, net_loss, notes, prev_month_writeoffs, process_loss, recent_writeoffs, statistics, success, timestamps, top_reasons, total_events, total_loss, total_writeoffs, trends, utils, v_writeoff_trends, view, witness, writeoff_analytics, writeoff_details, writeoff_impact_tracking, writeoff_monthly_summary, writeoff_reasons, writeoffs, ytd_writeoffs

### wsgi
Tables used: app

## Detailed Table Usage

### a
- Used by modules: purchase_corrections, date_utils, conftest
- Files: 3
- Functions using this table:
  - get_month_year in puvi-backend/puvi-backend-main/utils/date_utils.py
  - batch_oil_used in puvi-backend/puvi-backend-main/utils/purchase_corrections.py

### above
- Used by modules: sku_production
- Files: 1
- Functions using this table:
  - get_production_summary_report in puvi-backend/puvi-backend-main/modules/sku_production.py

### action
- Used by modules: purchase_corrections
- Files: 1

### activecustomers
- Used by modules: sku_outbound
- Files: 1

### actual
- Used by modules: material_writeoff
- Files: 1
- Functions using this table:
  - get_unified_writeoff_inventory in puvi-backend/puvi-backend-main/modules/material_writeoff.py

### actual_hours
- Used by modules: cost_management
- Files: 1

### address
- Used by modules: masters_common, locations, customers
- Files: 3

### adjustable_fields
- Used by modules: tm_input_operations
- Files: 1

### adjustment_options
- Used by modules: tm_input_operations
- Files: 1

### adjustments
- Used by modules: tm_input_operations, tm_main
- Files: 2

### age_days
- Used by modules: material_writeoff, material_sales
- Files: 2

### alerts
- Used by modules: material_writeoff, writeoff_analytics
- Files: 2

### allocation_id
- Used by modules: tm_configs
- Files: 1

### allocations
- Used by modules: material_sales, tm_output_operations, test_auto_deductions, test_stock_ledger_and_cost_flow, expiry_utils, sku_outbound, sku_production, tm_configs
- Files: 8

### allow_backdated_entries
- Used by modules: opening_balance
- Files: 1

### allow_headers
- Used by modules: app
- Files: 1

### an
- Used by modules: locations, masters_crud, customers, sku_management
- Files: 4
- Functions using this table:
  - update_customer in puvi-backend/puvi-backend-main/modules/customers.py
  - update_location in puvi-backend/puvi-backend-main/modules/locations.py
  - update_sku in puvi-backend/puvi-backend-main/modules/sku_management.py
  - update_record in puvi-backend/puvi-backend-main/modules/masters_crud.py
  - update_subcategory in puvi-backend/puvi-backend-main/modules/masters_crud.py

### any
- Used by modules: traceability
- Files: 1
- Functions using this table:
  - extract_oil_type_from_code in puvi-backend/puvi-backend-main/utils/traceability.py

### app
- Used by modules: conftest, test_smoke, wsgi
- Files: 3
- Functions using this table:
  - test_app_imports_and_registers_transaction_manager in puvi-backend/puvi-backend-main/tests/test_smoke.py
  - client in puvi-backend/puvi-backend-main/tests/conftest.py

### app_users
- Used by modules: test_sign_in_and_roles, auth, users
- Files: 3
- Functions using this table:
  - signed in puvi-backend/puvi-backend-main/tests/test_sign_in_and_roles.py
  - test_a_google_account_not_on_the_list_is_refused in puvi-backend/puvi-backend-main/tests/test_sign_in_and_roles.py
  - load_user in puvi-backend/puvi-backend-main/utils/auth.py
  - check_request in puvi-backend/puvi-backend-main/utils/auth.py
  - list_users in puvi-backend/puvi-backend-main/modules/users.py
  - ... and 3 more

### april
- Used by modules: traceability
- Files: 1
- Functions using this table:
  - get_financial_year in puvi-backend/puvi-backend-main/utils/traceability.py

### args
- Used by modules: locations, customers
- Files: 2
- Functions using this table:
  - validate_customer_data in puvi-backend/puvi-backend-main/modules/customers.py
  - validate_location_data in puvi-backend/puvi-backend-main/modules/locations.py

### assert
- Used by modules: test_stock_ledger_and_cost_flow
- Files: 1
- Functions using this table:
  - test_stock_endpoints in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py

### at
- Used by modules: test_auto_deductions
- Files: 1
- Functions using this table:
  - test_packing_refuses_oil_beyond_what_the_lot_holds in puvi-backend/puvi-backend-main/tests/test_auto_deductions.py

### audit
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - get_cost_element_history in puvi-backend/puvi-backend-main/modules/masters_crud.py

### available
- Used by modules: sku_outbound
- Files: 1
- Functions using this table:
  - create_outbound in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### available_batches
- Used by modules: sku_outbound
- Files: 1

### available_oil_types
- Used by modules: system_config
- Files: 1
- Functions using this table:
  - get_config in puvi-backend/puvi-backend-main/modules/system_config.py

### available_types
- Used by modules: blending
- Files: 1

### base
- Used by modules: sku_outbound
- Files: 1
- Functions using this table:
  - calculate_gst_amount in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### batch
- Used by modules: tm_output_operations, cost_management, test_auto_deductions, test_stock_ledger_and_cost_flow, test_purchase_corrections, tm_production_operations, app, sku_production, tm_configs, masters_crud, material_sales, stock_moves, writeoff_analytics, batch_production, stock_ledger, tm_input_operations, traceability, material_writeoff, opening_balance, purchase_corrections, cost_flow, db_utils
- Files: 24
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - _chain in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - test_rate_fix_flows_into_blend_and_bottle_cost in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - test_rate_fix_same_month_recomputes_linked_batch_with_unused_oil in puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py
  - test_gst_guard_covers_purchases_but_not_batches in puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py
  - ... and 46 more

### batch_activities
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - cost_elements_validation_report in puvi-backend/puvi-backend-main/modules/masters_crud.py

### batch_cost_details
- Used by modules: db_utils
- Files: 1

### batch_details
- Used by modules: writeoff_analytics
- Files: 1

### batch_extended_costs
- Used by modules: masters_crud, cost_management, tm_production_operations, db_utils, batch_production, masters_common, tm_configs
- Files: 7
- Functions using this table:
  - get_batch_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - update_batch in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - soft_delete_batch in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - add_batch in puvi-backend/puvi-backend-main/modules/batch_production.py
  - ... and 9 more

### batch_ids
- Used by modules: tm_output_operations
- Files: 1

### batch_time_tracking
- Used by modules: cost_management, db_utils
- Files: 2
- Functions using this table:
  - save_time_tracking in puvi-backend/puvi-backend-main/modules/cost_management.py
  - calculate_batch_costs in puvi-backend/puvi-backend-main/modules/cost_management.py
  - get_batch_cost_summary in puvi-backend/puvi-backend-main/modules/cost_management.py

### batches
- Used by modules: material_sales, tm_main, test_auto_deductions, tm_production_operations, blending, app, sku_production, batch_production, material_writeoff, opening_balance
- Files: 10
- Functions using this table:
  - get_material_sales_inventory in puvi-backend/puvi-backend-main/modules/material_sales.py
  - get_oilcake_for_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - get_sludge_for_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - allocate_oil_for_production in puvi-backend/puvi-backend-main/modules/sku_production.py

### batches_with_warnings
- Used by modules: cost_management
- Files: 1

### billed_hours
- Used by modules: cost_management
- Files: 1

### blend
- Used by modules: tm_production_operations
- Files: 2
- Functions using this table:
  - update_blend in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py

### blend_batch_components
- Used by modules: test_stock_ledger_and_cost_flow, stock_moves, tm_production_operations, blending, sku_production, db_utils, purchase_corrections, tm_configs, cost_flow
- Files: 9
- Functions using this table:
  - _chain in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - oil_sources in puvi-backend/puvi-backend-main/utils/stock_moves.py
  - _oil_lot in puvi-backend/puvi-backend-main/utils/cost_flow.py
  - batch_oil_used in puvi-backend/puvi-backend-main/utils/purchase_corrections.py
  - check_batch_dependencies in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - ... and 6 more

### blend_batches
- Used by modules: masters_crud, tm_main, tm_output_operations, test_auto_deductions, test_stock_ledger_and_cost_flow, stock_moves, tm_production_operations, blending, sku_production, corrections, db_utils, purchase_corrections, stock_ledger, tm_configs, cost_flow
- Files: 15
- Functions using this table:
  - _chain in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - test_rate_fix_flows_into_blend_and_bottle_cost in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - test_blend_refuses_when_a_lot_is_short in puvi-backend/puvi-backend-main/tests/test_auto_deductions.py
  - _lot_label in puvi-backend/puvi-backend-main/utils/stock_moves.py
  - oil_sources in puvi-backend/puvi-backend-main/utils/stock_moves.py
  - ... and 13 more

### blend_components
- Used by modules: tm_production_operations
- Files: 1

### blend_ids
- Used by modules: tm_output_operations
- Files: 1

### blends
- Used by modules: tm_main, tm_production_operations, test_stock_ledger_and_cost_flow, blending
- Files: 4

### bom_categories
- Used by modules: system_config
- Files: 1

### bom_category_mapping
- Used by modules: masters_common, system_config, db_utils
- Files: 3
- Functions using this table:
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - get_config in puvi-backend/puvi-backend-main/modules/system_config.py
  - get_bom_categories in puvi-backend/puvi-backend-main/modules/system_config.py
  - get_bom_materials in puvi-backend/puvi-backend-main/modules/system_config.py

### boss
- Used by modules: test_sign_in_and_roles
- Files: 1

### bottle_types
- Used by modules: system_config
- Files: 1

### bottles
- Used by modules: material_writeoff, tm_input_operations, system_config
- Files: 3

### byproduct_types
- Used by modules: material_sales
- Files: 2

### byproduct_writeoffs
- Used by modules: material_writeoff
- Files: 1

### byproducts
- Used by modules: material_writeoff
- Files: 1

### cake_details
- Used by modules: material_sales
- Files: 1

### cake_sales
- Used by modules: tm_production_operations
- Files: 1

### calculate_writeoff_impact
- Used by modules: writeoff_analytics
- Files: 1
- Functions using this table:
  - get_writeoff_impact in puvi-backend/puvi-backend-main/modules/writeoff_analytics.py

### cancelled
- Used by modules: sku_outbound
- Files: 1
- Functions using this table:
  - update_outbound_status in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### capabilities
- Used by modules: locations
- Files: 1

### caps
- Used by modules: system_config
- Files: 1

### cascade_fields
- Used by modules: tm_production_operations, tm_main, tm_configs
- Files: 3

### categories
- Used by modules: masters_crud, sku_production, system_config, masters_common, purchase_corrections, material_writeoff
- Files: 10

### categories_master
- Used by modules: masters_crud, sku_outbound, blending, purchase, db_utils, masters_common, material_writeoff
- Files: 7
- Functions using this table:
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - get_unified_writeoff_inventory in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - get_gst_rate_for_sku in puvi-backend/puvi-backend-main/modules/sku_outbound.py
  - get_categories in puvi-backend/puvi-backend-main/modules/masters_crud.py
  - get_subcategories in puvi-backend/puvi-backend-main/modules/masters_crud.py
  - ... and 10 more

### changes
- Used by modules: tm_output_operations, tm_production_operations
- Files: 2

### check_batch_dependencies
- Used by modules: tm_production_operations
- Files: 1

### check_blend_dependencies
- Used by modules: tm_production_operations
- Files: 1

### check_oil_cake_sale_dependencies
- Used by modules: tm_output_operations
- Files: 1

### check_outbound_dependencies
- Used by modules: tm_output_operations
- Files: 1

### check_purchase_dependencies
- Used by modules: tm_input_operations
- Files: 1
- Functions using this table:
  - check_reversal_possibility in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py

### check_sku_production_dependencies
- Used by modules: tm_output_operations
- Files: 1

### closed
- Used by modules: tm_input_operations
- Files: 1
- Functions using this table:
  - validate_purchase_return in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py

### coalesce
- Used by modules: stock_moves
- Files: 1
- Functions using this table:
  - sync_bulk_oil in puvi-backend/puvi-backend-main/utils/stock_moves.py

### codes
- Used by modules: traceability
- Files: 1
- Functions using this table:
  - generate_batch_code in puvi-backend/puvi-backend-main/utils/traceability.py

### completed
- Used by modules: sku_management
- Files: 1
- Functions using this table:
  - bulk_update_weights in puvi-backend/puvi-backend-main/modules/sku_management.py

### completed_with_errors
- Used by modules: app
- Files: 1

### component_id
- Used by modules: tm_production_operations, tm_configs
- Files: 2

### components
- Used by modules: tm_production_operations, test_auto_deductions, tm_configs, blending
- Files: 4

### config
- Used by modules: db_utils
- Files: 23

### configuration_status
- Used by modules: masters_crud
- Files: 1

### configurations
- Used by modules: opening_balance
- Files: 1
- Functions using this table:
  - configure_system in puvi-backend/puvi-backend-main/modules/opening_balance.py

### configured_materials
- Used by modules: masters_crud
- Files: 1

### correction_capabilities
- Used by modules: tm_main
- Files: 1

### correction_categories
- Used by modules: test_sign_in_and_roles, purchase_corrections, corrections
- Files: 3
- Functions using this table:
  - _category in puvi-backend/puvi-backend-main/tests/test_sign_in_and_roles.py
  - validate_reason in puvi-backend/puvi-backend-main/utils/corrections.py
  - entry_view in puvi-backend/puvi-backend-main/utils/purchase_corrections.py

### correction_edit_window_hours
- Used by modules: corrections
- Files: 1

### correction_methods
- Used by modules: tm_main
- Files: 1

### correction_options
- Used by modules: tm_input_operations, tm_main
- Files: 2

### correction_status
- Used by modules: tm_input_operations
- Files: 1

### corrections
- Used by modules: tm_main
- Files: 1

### cos
- Used by modules: traceability
- Files: 1

### cost
- Used by modules: cost_management, package_sizes
- Files: 2
- Functions using this table:
  - update_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - bulk_update_package_sizes in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - bulk_update_cost_elements in puvi-backend/puvi-backend-main/modules/cost_management.py

### cost_corrections
- Used by modules: purchase_corrections, cost_flow, test_stock_ledger_and_cost_flow, test_purchase_corrections
- Files: 4
- Functions using this table:
  - entry_view in puvi-backend/puvi-backend-main/utils/purchase_corrections.py

### cost_details
- Used by modules: test_auto_deductions, batch_production
- Files: 2

### cost_element_activities
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - get_cost_element_activities in puvi-backend/puvi-backend-main/modules/masters_crud.py

### cost_element_categories
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - get_cost_element_categories in puvi-backend/puvi-backend-main/modules/masters_crud.py

### cost_element_rate_history
- Used by modules: masters_crud, cost_management, db_utils
- Files: 3
- Functions using this table:
  - get_rate_history in puvi-backend/puvi-backend-main/modules/cost_management.py
  - bulk_update_cost_elements in puvi-backend/puvi-backend-main/modules/masters_crud.py
  - get_cost_element_history in puvi-backend/puvi-backend-main/modules/masters_crud.py

### cost_element_unit_types
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - get_cost_element_unit_types in puvi-backend/puvi-backend-main/modules/masters_crud.py
  - get_cost_element_calculation_methods in puvi-backend/puvi-backend-main/modules/masters_crud.py

### cost_element_usage_stats
- Used by modules: cost_management
- Files: 1
- Functions using this table:
  - get_usage_stats in puvi-backend/puvi-backend-main/modules/cost_management.py

### cost_elements
- Used by modules: masters_crud, cost_management, system_config, batch_production, masters_common
- Files: 24

### cost_elements_master
- Used by modules: masters_crud, cost_management, tm_production_operations, package_sizes, sku_production, system_config, db_utils, batch_production, masters_common
- Files: 9
- Functions using this table:
  - get_batch_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - get_package_sizes in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - get_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - create_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - ... and 23 more

### cost_override_log
- Used by modules: masters_common, cost_management, db_utils, tm_configs
- Files: 4
- Functions using this table:
  - save_batch_costs in puvi-backend/puvi-backend-main/modules/cost_management.py

### costcapture
- Used by modules: sku_production
- Files: 1
- Functions using this table:
  - create_sku_production in puvi-backend/puvi-backend-main/modules/sku_production.py

### costs
- Used by modules: cost_management, sku_outbound
- Files: 2

### created_at
- Used by modules: sku_production
- Files: 1
- Functions using this table:
  - create_sku_production in puvi-backend/puvi-backend-main/modules/sku_production.py

### csv
- Used by modules: opening_balance, masters_crud
- Files: 2
- Functions using this table:
  - import_opening_balances in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - export_to_csv in puvi-backend/puvi-backend-main/modules/masters_crud.py
  - import_from_csv in puvi-backend/puvi-backend-main/modules/masters_crud.py

### current
- Used by modules: writeoff_analytics
- Files: 1
- Functions using this table:
  - refresh_writeoff_metrics in puvi-backend/puvi-backend-main/modules/writeoff_analytics.py

### current_date
- Used by modules: sku_production, expiry_utils
- Files: 2
- Functions using this table:
  - check_near_expiry_items in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - get_expiry_alert_summary in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - create_sku_production in puvi-backend/puvi-backend-main/modules/sku_production.py

### customer_ship_to_locations
- Used by modules: customers, sku_outbound
- Files: 2
- Functions using this table:
  - generate_ship_to_code in puvi-backend/puvi-backend-main/modules/customers.py
  - get_customers in puvi-backend/puvi-backend-main/modules/customers.py
  - get_customer_details in puvi-backend/puvi-backend-main/modules/customers.py
  - delete_customer in puvi-backend/puvi-backend-main/modules/customers.py
  - get_ship_to_locations in puvi-backend/puvi-backend-main/modules/customers.py
  - ... and 6 more

### customers
- Used by modules: tm_output_operations, sku_outbound, app, locations, customers
- Files: 16
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - get_outbound_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - list_outbounds_with_status in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - generate_customer_code in puvi-backend/puvi-backend-main/modules/customers.py
  - generate_ship_to_code in puvi-backend/puvi-backend-main/modules/customers.py
  - ... and 20 more

### database
- Used by modules: masters_crud, tm_input_operations, traceability, cost_management, blending, sku_production, system_config, masters_common, material_writeoff
- Files: 9
- Functions using this table:
  - generate_batch_traceable_code in puvi-backend/puvi-backend-main/utils/traceability.py
  - get_field_classification in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - validate_field in puvi-backend/puvi-backend-main/modules/masters_common.py
  - get_unified_writeoff_inventory in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - ... and 8 more

### date
- Used by modules: traceability
- Files: 1
- Functions using this table:
  - get_financial_year in puvi-backend/puvi-backend-main/utils/traceability.py

### datetime
- Used by modules: tm_output_operations, cost_management, test_stock_ledger_and_cost_flow, test_purchase_corrections, tm_production_operations, package_sizes, app, sku_production, masters_common, inventory_utils, tm_configs, masters_crud, corrections, date_utils, tm_input_operations, traceability, sku_management, expiry_utils, sku_outbound, opening_balance, purchase_corrections, test_correction_rules, test_live_rows_only, tm_main, blending
- Files: 26
- Functions using this table:
  - calculate_expiry_date in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - cancel_row in puvi-backend/puvi-backend-main/utils/corrections.py
  - get_edit_status in puvi-backend/puvi-backend-main/transaction_management/tm_configs.py

### dateutil
- Used by modules: expiry_utils
- Files: 1

### days
- Used by modules: masters_crud, sku_production, cost_management
- Files: 3

### db_utils
- Used by modules: tm_output_operations, cost_management, tm_production_operations, package_sizes, app, sku_production, customers, system_config, masters_common, masters_crud, material_sales, writeoff_analytics, batch_production, stock_ledger, tm_input_operations, sku_management, sku_outbound, purchase, users, material_writeoff, opening_balance, purchase_corrections, tm_main, blending, locations
- Files: 25

### decimal
- Used by modules: tm_output_operations, cost_management, test_auto_deductions, test_stock_ledger_and_cost_flow, test_purchase_corrections, tm_production_operations, package_sizes, sku_production, masters_common, inventory_utils, masters_crud, material_sales, stock_moves, test_invariants, writeoff_analytics, batch_production, validation, stock_ledger, tm_input_operations, sku_management, expiry_utils, sku_outbound, purchase, invariants, opening_balance, purchase_corrections, cost_flow, blending, locations
- Files: 30

### decimal_places
- Used by modules: masters_common, masters_crud
- Files: 2

### dedicated
- Used by modules: batch_production
- Files: 1
- Functions using this table:
  - get_oil_cake_rates in puvi-backend/puvi-backend-main/modules/batch_production.py

### delivery_location_type
- Used by modules: sku_outbound
- Files: 1
- Functions using this table:
  - create_outbound in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### delivery_notes
- Used by modules: tm_configs
- Files: 1

### density_values
- Used by modules: system_config
- Files: 1

### dependants
- Used by modules: purchase_corrections
- Files: 2

### dependencies
- Used by modules: masters_crud, tm_output_operations, sku_management, tm_production_operations, locations, masters_common
- Files: 6

### dependency_details
- Used by modules: tm_input_operations
- Files: 1

### details
- Used by modules: locations
- Files: 1

### display
- Used by modules: package_sizes
- Files: 1
- Functions using this table:
  - bulk_update_package_sizes in puvi-backend/puvi-backend-main/modules/package_sizes.py

### drying_loss
- Used by modules: tm_production_operations, tm_configs, batch_production
- Files: 3

### edit_status
- Used by modules: tm_production_operations, tm_output_operations, tm_configs
- Files: 3

### editable_fields
- Used by modules: tm_output_operations, tm_production_operations
- Files: 2

### either
- Used by modules: purchase_corrections
- Files: 1
- Functions using this table:
  - apply_rate_rule in puvi-backend/puvi-backend-main/utils/purchase_corrections.py

### endpoints
- Used by modules: app
- Files: 1

### entries
- Used by modules: opening_balance
- Files: 1

### error_details
- Used by modules: opening_balance
- Files: 1

### errors
- Used by modules: masters_crud, tm_input_operations, sku_management, app, customers, db_utils, locations, opening_balance
- Files: 8

### every
- Used by modules: cost_flow
- Files: 1

### existing
- Used by modules: traceability, cost_management, expiry_utils, tm_production_operations, package_sizes, batch_production, opening_balance, inventory_utils
- Files: 8
- Functions using this table:
  - update_inventory in puvi-backend/puvi-backend-main/inventory_utils.py
  - get_next_batch_serial in puvi-backend/puvi-backend-main/utils/traceability.py
  - update_expiry_tracking in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - update_batch in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - create_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - ... and 5 more

### expiry
- Used by modules: expiry_utils, tm_output_operations, sku_outbound
- Files: 3
- Functions using this table:
  - update_expiry_tracking in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - delete_sku_production in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - create_outbound in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### expiry_details
- Used by modules: sku_production
- Files: 1

### expiry_status
- Used by modules: sku_production, sku_outbound
- Files: 2

### expiry_tracking_status
- Used by modules: sku_production
- Files: 1

### expose_headers
- Used by modules: app
- Files: 1

### extended_costs
- Used by modules: cost_management, tm_production_operations, batch_production
- Files: 3

### failed_updates
- Used by modules: masters_crud
- Files: 1

### features
- Used by modules: app, tm_main
- Files: 2

### fictitious
- Used by modules: test_sign_in_and_roles, corrections, test_purchase_corrections
- Files: 3

### field_edit_rules
- Used by modules: tm_input_operations
- Files: 1
- Functions using this table:
  - get_field_classification in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py

### fields
- Used by modules: masters_common, masters_crud
- Files: 2

### finished_products
- Used by modules: material_writeoff
- Files: 1

### first
- Used by modules: purchase, sku_outbound
- Files: 2
- Functions using this table:
  - get_gst_rate_for_sku in puvi-backend/puvi-backend-main/modules/sku_outbound.py
  - create_material in puvi-backend/puvi-backend-main/modules/purchase.py

### fixed_sequences
- Used by modules: db_utils
- Files: 1

### flask
- Used by modules: tm_output_operations, auth, cost_management, tm_production_operations, package_sizes, app, sku_production, customers, system_config, masters_crud, material_sales, writeoff_analytics, batch_production, stock_ledger, tm_input_operations, sku_management, sku_outbound, purchase, users, material_writeoff, opening_balance, purchase_corrections, tm_main, blending, locations
- Files: 25

### flask_cors
- Used by modules: app
- Files: 1

### for
- Used by modules: sku_management
- Files: 1
- Functions using this table:
  - bulk_update_weights in puvi-backend/puvi-backend-main/modules/sku_management.py

### from_history
- Used by modules: sku_production
- Files: 1

### frontend
- Used by modules: sku_production, batch_production
- Files: 2
- Functions using this table:
  - create_sku_production in puvi-backend/puvi-backend-main/modules/sku_production.py
  - add_batch in puvi-backend/puvi-backend-main/modules/batch_production.py

### global
- Used by modules: app
- Files: 1
- Functions using this table:
  - manual_sync_sequences in puvi-backend/puvi-backend-main/app.py

### gns
- Used by modules: traceability
- Files: 1

### grouped_batches
- Used by modules: blending
- Files: 1

### gst
- Used by modules: sku_outbound
- Files: 1
- Functions using this table:
  - calculate_base_from_inclusive in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### gst_rates
- Used by modules: system_config
- Files: 1

### gst_return_filings
- Used by modules: test_purchase_corrections, corrections, test_correction_rules
- Files: 3
- Functions using this table:
  - test_gst_filed_month_needs_admin_and_warns in puvi-backend/puvi-backend-main/tests/test_correction_rules.py
  - test_gst_guard_covers_purchases_but_not_batches in puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py
  - correction_policy in puvi-backend/puvi-backend-main/utils/corrections.py

### gst_status
- Used by modules: masters_crud
- Files: 1

### gunny_bags
- Used by modules: material_sales
- Files: 1

### handling_charges
- Used by modules: purchase, purchase_corrections, tm_configs
- Files: 3

### has_dependencies
- Used by modules: masters_crud, tm_input_operations, tm_output_operations, tm_production_operations, locations, masters_common
- Files: 6

### has_items
- Used by modules: tm_main
- Files: 1

### has_transactions
- Used by modules: opening_balance
- Files: 1

### has_warnings
- Used by modules: cost_management
- Files: 1

### high_confidence_suggestions
- Used by modules: masters_crud
- Files: 1

### hours
- Used by modules: cost_management
- Files: 1

### html
- Used by modules: date_utils
- Files: 1
- Functions using this table:
  - date_to_day_number in puvi-backend/puvi-backend-main/utils/date_utils.py
  - parse_date in puvi-backend/puvi-backend-main/utils/date_utils.py

### if
- Used by modules: masters_crud, tm_output_operations, tm_production_operations
- Files: 3
- Functions using this table:
  - update_sku_production in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - update_outbound in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - update_oil_cake_sale in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - update_batch in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - update_blend in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - ... and 2 more

### immutable_allocation_fields
- Used by modules: tm_configs
- Files: 1

### immutable_component_fields
- Used by modules: tm_production_operations, tm_configs
- Files: 2

### immutable_fields
- Used by modules: tm_production_operations, tm_main, tm_configs
- Files: 3

### immutable_item_fields
- Used by modules: tm_configs
- Files: 1

### impact
- Used by modules: material_writeoff, writeoff_analytics
- Files: 2
- Functions using this table:
  - add_sku_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - add_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - add_oilcake_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - add_sludge_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - refresh_writeoff_metrics in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - ... and 1 more

### in
- Used by modules: masters_crud, sku_management, package_sizes
- Files: 3
- Functions using this table:
  - bulk_update_package_sizes in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - bulk_update_weights in puvi-backend/puvi-backend-main/modules/sku_management.py
  - bulk_update_cost_elements in puvi-backend/puvi-backend-main/modules/masters_crud.py

### include_dependencies
- Used by modules: masters_crud
- Files: 1

### inclusive
- Used by modules: sku_outbound
- Files: 1
- Functions using this table:
  - create_outbound in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### invariants
- Used by modules: test_invariants, test_stock_ledger_and_cost_flow, test_purchase_corrections
- Files: 3

### inventory
- Used by modules: test_auto_deductions, test_stock_ledger_and_cost_flow, test_purchase_corrections, tm_production_operations, inventory_utils, test_sign_in_and_roles, masters_crud, material_sales, stock_moves, test_invariants, batch_production, stock_ledger, tm_input_operations, purchase, invariants, material_writeoff, opening_balance, purchase_corrections, cost_flow, blending, db_utils
- Files: 23
- Functions using this table:
  - update_inventory in puvi-backend/puvi-backend-main/inventory_utils.py
  - _material in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - _chain in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - _material in puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py
  - _stock in puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py
  - ... and 34 more

### inventory_items
- Used by modules: material_writeoff, material_sales
- Files: 2

### inventory_utils
- Used by modules: purchase
- Files: 1

### invoice_exists
- Used by modules: tm_output_operations
- Files: 1

### is
- Used by modules: sku_management
- Files: 1
- Functions using this table:
  - calculate_recommended_weights in puvi-backend/puvi-backend-main/modules/sku_management.py

### issues
- Used by modules: masters_crud, tm_input_operations
- Files: 2

### it
- Used by modules: purchase_corrections, blending
- Files: 2
- Functions using this table:
  - create_blend in puvi-backend/puvi-backend-main/modules/blending.py

### item_id
- Used by modules: tm_configs
- Files: 1

### item_validations
- Used by modules: tm_input_operations
- Files: 1

### items
- Used by modules: test_sign_in_and_roles, tm_main, tm_output_operations, tm_input_operations, test_auto_deductions, test_stock_ledger_and_cost_flow, test_purchase_corrections, sku_outbound, test_invariants, purchase, sku_production, material_writeoff, purchase_corrections, tm_configs
- Files: 14

### its
- Used by modules: corrections, cost_flow
- Files: 2
- Functions using this table:
  - _oil_lot in puvi-backend/puvi-backend-main/utils/cost_flow.py
  - cancel_row in puvi-backend/puvi-backend-main/utils/corrections.py

### javascript
- Used by modules: validation
- Files: 1
- Functions using this table:
  - safe_decimal in puvi-backend/puvi-backend-main/utils/validation.py
  - safe_float in puvi-backend/puvi-backend-main/utils/validation.py

### json_populate_recordset
- Used by modules: conftest
- Files: 1
- Functions using this table:
  - _build_template in puvi-backend/puvi-backend-main/tests/conftest.py

### json_sort_keys
- Used by modules: app
- Files: 1

### kept
- Used by modules: stock_ledger
- Files: 1
- Functions using this table:
  - stock_reconcile in puvi-backend/puvi-backend-main/modules/stock_ledger.py

### keywords
- Used by modules: masters_common, system_config
- Files: 2

### labels
- Used by modules: system_config
- Files: 1

### labor_rates
- Used by modules: system_config
- Files: 1

### last_batch_rates
- Used by modules: batch_production
- Files: 1

### last_updated
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - update_record in puvi-backend/puvi-backend-main/modules/masters_crud.py

### ledger
- Used by modules: stock_ledger
- Files: 1
- Functions using this table:
  - stock_reconcile in puvi-backend/puvi-backend-main/modules/stock_ledger.py

### list_batches_with_status
- Used by modules: tm_production_operations
- Files: 1

### list_blends_with_status
- Used by modules: tm_production_operations
- Files: 1

### list_fields
- Used by modules: tm_main, tm_configs
- Files: 2

### list_oil_cake_sales_with_status
- Used by modules: tm_output_operations
- Files: 1

### list_outbounds_with_status
- Used by modules: tm_output_operations
- Files: 1

### list_sku_productions_with_status
- Used by modules: tm_output_operations
- Files: 1

### litres
- Used by modules: masters_common
- Files: 1

### loading_charges
- Used by modules: purchase_corrections, tm_input_operations, tm_configs
- Files: 3

### location
- Used by modules: expiry_utils, locations, sku_outbound
- Files: 3
- Functions using this table:
  - update_expiry_tracking_on_transfer in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - update_expiry_tracking_location in puvi-backend/puvi-backend-main/modules/sku_outbound.py
  - check_location_dependencies in puvi-backend/puvi-backend-main/modules/locations.py

### locations
- Used by modules: app, locations, sku_outbound
- Files: 11

### locations_master
- Used by modules: tm_output_operations, expiry_utils, sku_outbound, app, sku_production, locations
- Files: 6
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - check_near_expiry_items in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - get_fefo_allocation in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - repair_missing_locations in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - get_outbound_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - ... and 21 more

### logistics_costs
- Used by modules: sku_outbound
- Files: 1

### low_confidence_suggestions
- Used by modules: masters_crud
- Files: 1

### mapped_materials
- Used by modules: masters_crud
- Files: 1

### margin_analysis
- Used by modules: sku_outbound
- Files: 1

### master_types
- Used by modules: masters_crud
- Files: 1

### masters
- Used by modules: app
- Files: 51

### masters_audit_log
- Used by modules: masters_common, opening_balance, sku_management, db_utils
- Files: 4
- Functions using this table:
  - log_audit in puvi-backend/puvi-backend-main/modules/masters_common.py
  - initialize_system in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - close_financial_year in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - update_sku in puvi-backend/puvi-backend-main/modules/sku_management.py
  - bulk_update_weights in puvi-backend/puvi-backend-main/modules/sku_management.py

### masters_common
- Used by modules: masters_crud
- Files: 1

### material
- Used by modules: batch_production, masters_crud, stock_moves
- Files: 3
- Functions using this table:
  - add_batch in puvi-backend/puvi-backend-main/modules/batch_production.py
  - apply_oil_suggestions in puvi-backend/puvi-backend-main/modules/masters_crud.py

### material_categories
- Used by modules: masters_common, system_config
- Files: 2

### material_details
- Used by modules: writeoff_analytics
- Files: 1

### material_name
- Used by modules: purchase
- Files: 1

### material_requirements
- Used by modules: sku_production
- Files: 1

### material_sales
- Used by modules: material_sales
- Files: 1

### material_tags
- Used by modules: masters_common, purchase
- Files: 2
- Functions using this table:
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - get_materials in puvi-backend/puvi-backend-main/modules/purchase.py
  - create_material in puvi-backend/puvi-backend-main/modules/purchase.py

### material_writeoffs
- Used by modules: tm_input_operations, tm_main, writeoff_analytics, corrections, db_utils, masters_common, opening_balance, tm_configs, material_writeoff
- Files: 9
- Functions using this table:
  - adjust_writeoff in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - list_writeoffs_with_status in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - get_writeoff_for_adjustment in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - add_sku_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - ... and 10 more

### materials
- Used by modules: tm_output_operations, test_auto_deductions, test_stock_ledger_and_cost_flow, test_purchase_corrections, tm_production_operations, app, sku_production, system_config, masters_common, test_sign_in_and_roles, masters_crud, stock_moves, test_invariants, writeoff_analytics, batch_production, stock_ledger, test_corrections, tm_input_operations, traceability, purchase, material_writeoff, opening_balance, purchase_corrections, blending, db_utils
- Files: 36
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - _material in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - _material in puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py
  - _purchasable_material in puvi-backend/puvi-backend-main/tests/test_invariants.py
  - _stock_packing_materials in puvi-backend/puvi-backend-main/tests/test_auto_deductions.py
  - ... and 52 more

### medium_confidence_suggestions
- Used by modules: masters_crud
- Files: 1

### methods
- Used by modules: app
- Files: 1

### migrations
- Used by modules: conftest
- Files: 1

### mismatches
- Used by modules: stock_ledger, test_stock_ledger_and_cost_flow
- Files: 2

### missing_activities
- Used by modules: masters_crud
- Files: 1

### missing_costs
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - cost_elements_validation_report in puvi-backend/puvi-backend-main/modules/masters_crud.py

### mixed_oil_types
- Used by modules: blending
- Files: 1

### modules
- Used by modules: masters_crud, tm_main, test_auto_deductions, test_stock_ledger_and_cost_flow, test_purchase_corrections, app, purchase_corrections
- Files: 7
- Functions using this table:
  - _stock_packing_materials in puvi-backend/puvi-backend-main/tests/test_auto_deductions.py

### month_writeoffs
- Used by modules: writeoff_analytics
- Files: 1

### monthly
- Used by modules: material_writeoff
- Files: 1
- Functions using this table:
  - add_sku_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - add_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - add_oilcake_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - add_sludge_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - refresh_writeoff_metrics in puvi-backend/puvi-backend-main/modules/material_writeoff.py

### movements
- Used by modules: sku_outbound
- Files: 1

### mrp
- Used by modules: tm_configs
- Files: 1

### mrp_history
- Used by modules: sku_production
- Files: 1

### multiple
- Used by modules: batch_production
- Files: 1
- Functions using this table:
  - get_oil_types in puvi-backend/puvi-backend-main/modules/batch_production.py

### mus
- Used by modules: traceability
- Files: 1

### net
- Used by modules: material_sales
- Files: 1
- Functions using this table:
  - add_material_sale in puvi-backend/puvi-backend-main/modules/material_sales.py

### net_loss
- Used by modules: material_writeoff, tm_input_operations, tm_configs, writeoff_analytics
- Files: 4

### new_location_id
- Used by modules: expiry_utils
- Files: 1
- Functions using this table:
  - update_expiry_tracking_on_transfer in puvi-backend/puvi-backend-main/utils/expiry_utils.py

### new_values
- Used by modules: tm_main
- Files: 1

### newest
- Used by modules: stock_moves
- Files: 1
- Functions using this table:
  - sync_bulk_oil in puvi-backend/puvi-backend-main/utils/stock_moves.py

### nos
- Used by modules: material_sales
- Files: 1

### notes
- Used by modules: tm_input_operations, tm_output_operations, material_sales, cost_management, tm_production_operations, sku_outbound, writeoff_analytics, sku_production, locations, batch_production, masters_common, opening_balance, tm_configs, material_writeoff
- Files: 14

### numbers
- Used by modules: masters_common
- Files: 1

### oil
- Used by modules: material_writeoff, sku_production, tm_output_operations, tm_production_operations
- Files: 11
- Functions using this table:
  - update_oil_cake_sale in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - update_batch in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - add_oilcake_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - extract_variety_code_from_oil_source in puvi-backend/puvi-backend-main/modules/sku_production.py

### oil_allocations
- Used by modules: sku_production, tm_output_operations, test_auto_deductions
- Files: 3

### oil_cake_inventory
- Used by modules: material_sales, tm_output_operations, tm_production_operations, db_utils, batch_production, material_writeoff
- Files: 7
- Functions using this table:
  - soft_delete_oil_cake_sale in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - update_batch in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - soft_delete_batch in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - get_material_sales_inventory in puvi-backend/puvi-backend-main/modules/material_sales.py
  - add_material_sale in puvi-backend/puvi-backend-main/modules/material_sales.py
  - ... and 5 more

### oil_cake_rate_master
- Used by modules: batch_production
- Files: 1
- Functions using this table:
  - get_oil_cake_rates in puvi-backend/puvi-backend-main/modules/batch_production.py

### oil_cake_sale_allocations
- Used by modules: material_sales, tm_output_operations, tm_production_operations, db_utils, tm_configs
- Files: 5
- Functions using this table:
  - get_oil_cake_sale_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - soft_delete_oil_cake_sale in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - check_batch_dependencies in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - add_material_sale in puvi-backend/puvi-backend-main/modules/material_sales.py
  - get_material_sales_history in puvi-backend/puvi-backend-main/modules/material_sales.py

### oil_cake_sales
- Used by modules: tm_main, tm_output_operations, material_sales, corrections, db_utils, batch_production, tm_configs
- Files: 8
- Functions using this table:
  - check_oil_cake_sale_dependencies in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - get_oil_cake_sale_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - update_oil_cake_sale in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - soft_delete_oil_cake_sale in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - list_oil_cake_sales_with_status in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - ... and 3 more

### oil_products
- Used by modules: masters_crud
- Files: 1

### oil_sources
- Used by modules: sku_production
- Files: 1

### oil_subcategory
- Used by modules: masters_crud
- Files: 1

### oil_to_product
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - get_production_flow in puvi-backend/puvi-backend-main/modules/masters_crud.py

### oil_types
- Used by modules: material_sales, blending, system_config, batch_production, material_writeoff
- Files: 7

### oil_used_liters
- Used by modules: tm_configs
- Files: 1

### oils
- Used by modules: stock_ledger, test_auto_deductions, test_stock_ledger_and_cost_flow
- Files: 3

### old_values
- Used by modules: tm_main
- Files: 1

### oldest_stock_days
- Used by modules: material_writeoff, material_sales
- Files: 2

### opening
- Used by modules: opening_balance
- Files: 1
- Functions using this table:
  - save_opening_balances in puvi-backend/puvi-backend-main/modules/opening_balance.py

### opening_balances
- Used by modules: opening_balance, db_utils
- Files: 2
- Functions using this table:
  - get_system_status in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - get_materials_for_opening in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - save_opening_balances in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - initialize_system in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - close_financial_year in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - ... and 2 more

### operation
- Used by modules: locations, tm_main, customers
- Files: 3
- Functions using this table:
  - update_transaction in puvi-backend/puvi-backend-main/transaction_management/tm_main.py
  - validate_customer_data in puvi-backend/puvi-backend-main/modules/customers.py
  - validate_location_data in puvi-backend/puvi-backend-main/modules/locations.py

### options
- Used by modules: masters_crud, auth, package_sizes, app, masters_common
- Files: 5

### origins
- Used by modules: app
- Files: 1

### orphaned_oil_types
- Used by modules: masters_crud
- Files: 1

### outbound
- Used by modules: tm_output_operations
- Files: 1
- Functions using this table:
  - update_outbound in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - trigger_invoice_boundary in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py

### outbound_id
- Used by modules: tm_configs
- Files: 1

### outbound_item_id
- Used by modules: tm_configs
- Files: 1

### outbound_items
- Used by modules: tm_output_operations
- Files: 1

### outbound_transactions
- Used by modules: locations
- Files: 1

### outbounds
- Used by modules: app, tm_main, tm_output_operations, sku_outbound
- Files: 4

### outsourced
- Used by modules: blending
- Files: 1
- Functions using this table:
  - get_batches_for_oil_type in puvi-backend/puvi-backend-main/modules/blending.py

### overdrawn_lots
- Used by modules: stock_ledger, test_stock_ledger_and_cost_flow
- Files: 2

### ownership
- Used by modules: locations
- Files: 1

### package
- Used by modules: sku_management, package_sizes
- Files: 2
- Functions using this table:
  - create_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - update_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - delete_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - bulk_update_package_sizes in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - calculate_oil_weight in puvi-backend/puvi-backend-main/modules/sku_management.py

### package_sizes
- Used by modules: system_config, package_sizes
- Files: 2

### package_sizes_master
- Used by modules: masters_crud, package_sizes, sku_production, db_utils, masters_common
- Files: 5
- Functions using this table:
  - get_package_sizes in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - get_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - create_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - update_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - delete_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py
  - ... and 6 more

### packaged
- Used by modules: sku_management
- Files: 1
- Functions using this table:
  - bulk_update_weights in puvi-backend/puvi-backend-main/modules/sku_management.py

### packing_costs
- Used by modules: sku_production
- Files: 1

### packing_loss
- Used by modules: tm_configs
- Files: 1

### pages
- Used by modules: masters_crud, sku_management
- Files: 2

### parameters
- Used by modules: masters_crud, cost_management, sku_outbound
- Files: 3
- Functions using this table:
  - get_sales_summary in puvi-backend/puvi-backend-main/modules/sku_outbound.py
  - get_validation_report in puvi-backend/puvi-backend-main/modules/cost_management.py
  - cost_elements_validation_report in puvi-backend/puvi-backend-main/modules/masters_crud.py

### pathlib
- Used by modules: conftest
- Files: 1

### payment_notes
- Used by modules: tm_configs
- Files: 1

### payment_status
- Used by modules: tm_configs
- Files: 1

### payment_terms
- Used by modules: tm_configs
- Files: 1

### pendingdeliveries
- Used by modules: sku_outbound
- Files: 1

### permissions
- Used by modules: tm_main, tm_output_operations, tm_production_operations
- Files: 3

### pool
- Used by modules: stock_moves
- Files: 1
- Functions using this table:
  - sync_bulk_oil in puvi-backend/puvi-backend-main/utils/stock_moves.py

### prev_month_writeoffs
- Used by modules: writeoff_analytics
- Files: 1

### previous
- Used by modules: tm_input_operations
- Files: 1
- Functions using this table:
  - validate_purchase_return in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py

### process_loss
- Used by modules: writeoff_analytics
- Files: 1

### product
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - validate_oil_configuration in puvi-backend/puvi-backend-main/modules/masters_crud.py

### product_details
- Used by modules: sku_production
- Files: 1

### production
- Used by modules: expiry_utils
- Files: 1
- Functions using this table:
  - calculate_expiry_date in puvi-backend/puvi-backend-main/utils/expiry_utils.py

### production_date
- Used by modules: batch_production
- Files: 1

### production_details
- Used by modules: sku_production
- Files: 1

### production_stats
- Used by modules: sku_management
- Files: 1

### production_units
- Used by modules: traceability, db_utils
- Files: 2
- Functions using this table:
  - generate_batch_traceable_code in puvi-backend/puvi-backend-main/utils/traceability.py
  - generate_batch_traceable_code_alternative in puvi-backend/puvi-backend-main/utils/traceability.py
  - generate_blend_traceable_code in puvi-backend/puvi-backend-main/utils/traceability.py

### productions
- Used by modules: tm_main, tm_output_operations, sku_management, app, sku_production
- Files: 5

### products
- Used by modules: masters_crud, db_utils
- Files: 2

### public
- Used by modules: corrections, conftest
- Files: 2
- Functions using this table:
  - _build_template in puvi-backend/puvi-backend-main/tests/conftest.py
  - copy_row in puvi-backend/puvi-backend-main/utils/corrections.py
  - _require_active in puvi-backend/puvi-backend-main/utils/corrections.py
  - supersede_row in puvi-backend/puvi-backend-main/utils/corrections.py
  - reverse_row in puvi-backend/puvi-backend-main/utils/corrections.py
  - ... and 4 more

### purchase_corrections
- Used by modules: purchase_corrections
- Files: 1

### purchase_ids
- Used by modules: tm_output_operations
- Files: 1

### purchase_items
- Used by modules: tm_input_operations, test_stock_ledger_and_cost_flow, test_purchase_corrections, purchase, corrections, invariants, db_utils, batch_production, masters_common, purchase_corrections, stock_ledger, tm_configs, test_correction_rules
- Files: 13
- Functions using this table:
  - _chain in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - test_cancelled_entry_leaves_the_ledger in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - test_purchase_items_follow_their_purchase in puvi-backend/puvi-backend-main/tests/test_correction_rules.py
  - test_edit_quantity_within_window_keeps_code_and_posts_mirror in puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py
  - purchase_item_arithmetic in puvi-backend/puvi-backend-main/tests/invariants.py
  - ... and 12 more

### purchase_return_items
- Used by modules: tm_input_operations
- Files: 1
- Functions using this table:
  - validate_purchase_return in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - create_purchase_return in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - list_purchase_returns in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py

### purchase_returns
- Used by modules: tm_input_operations, tm_main
- Files: 2
- Functions using this table:
  - get_transaction_stats in puvi-backend/puvi-backend-main/transaction_management/tm_main.py
  - validate_purchase_return in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - create_purchase_return in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - list_purchases_with_correction_status in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - list_purchase_returns in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - ... and 3 more

### purchases
- Used by modules: tm_output_operations, test_stock_ledger_and_cost_flow, test_purchase_corrections, app, sku_production, masters_common, tm_configs, test_sign_in_and_roles, corrections, batch_production, stock_ledger, test_corrections, tm_input_operations, purchase, invariants, opening_balance, purchase_corrections, test_correction_rules, test_live_rows_only, tm_main, blending, db_utils
- Files: 28
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - test_cancelled_entry_leaves_the_ledger in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - _purchase in puvi-backend/puvi-backend-main/tests/test_correction_rules.py
  - _row in puvi-backend/puvi-backend-main/tests/test_correction_rules.py
  - _first_purchase in puvi-backend/puvi-backend-main/tests/test_live_rows_only.py
  - ... and 27 more

### puvi
- Used by modules: auth
- Files: 1
- Functions using this table:
  - check_request in puvi-backend/puvi-backend-main/utils/auth.py

### quantity_needed
- Used by modules: sku_outbound
- Files: 1

### quantity_or_hours
- Used by modules: tm_production_operations
- Files: 1

### query
- Used by modules: masters_crud, tm_input_operations, tm_output_operations, sku_management, tm_production_operations, package_sizes, customers, locations, masters_common
- Files: 9
- Functions using this table:
  - update_sku_production in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - update_outbound in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - update_oil_cake_sale in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - update_batch in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - update_blend in puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
  - ... and 9 more

### r
- Used by modules: app
- Files: 1

### rate
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - bulk_update_cost_elements in puvi-backend/puvi-backend-main/modules/masters_crud.py

### rate_master
- Used by modules: batch_production
- Files: 1

### rates
- Used by modules: masters_crud, system_config, batch_production
- Files: 3
- Functions using this table:
  - bulk_update_cost_elements in puvi-backend/puvi-backend-main/modules/masters_crud.py

### readonly_fields
- Used by modules: masters_common
- Files: 1

### reasons
- Used by modules: material_writeoff, tm_input_operations, system_config
- Files: 3

### recent
- Used by modules: batch_production
- Files: 1
- Functions using this table:
  - get_oil_cake_rates in puvi-backend/puvi-backend-main/modules/batch_production.py

### recent_writeoffs
- Used by modules: material_writeoff, writeoff_analytics
- Files: 2

### recipes
- Used by modules: db_utils
- Files: 1

### recommendations
- Used by modules: masters_crud, sku_management
- Files: 2

### record
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - create_record in puvi-backend/puvi-backend-main/modules/masters_crud.py

### record_status
- Used by modules: test_corrections, test_purchase_corrections, corrections, purchase_corrections, test_correction_rules
- Files: 5

### records
- Used by modules: masters_crud, tm_main, expiry_utils
- Files: 3
- Functions using this table:
  - repair_missing_locations in puvi-backend/puvi-backend-main/utils/expiry_utils.py

### reference_documents
- Used by modules: sku_outbound
- Files: 1

### remaining
- Used by modules: material_writeoff, sku_outbound
- Files: 2
- Functions using this table:
  - add_sku_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - update_expiry_tracking_quantity in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### remarks
- Used by modules: tm_production_operations, tm_configs
- Files: 2

### replaces
- Used by modules: test_corrections, tm_input_operations, corrections, test_correction_rules
- Files: 4

### report_period_days
- Used by modules: masters_crud, cost_management
- Files: 2

### request
- Used by modules: tm_input_operations, tm_main, masters_crud, opening_balance
- Files: 4
- Functions using this table:
  - get_user_from_request in puvi-backend/puvi-backend-main/transaction_management/tm_main.py
  - adjust_writeoff in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - import_opening_balances in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - import_from_csv in puvi-backend/puvi-backend-main/modules/masters_crud.py

### required_elements
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - cost_elements_validation_report in puvi-backend/puvi-backend-main/modules/masters_crud.py

### results
- Used by modules: masters_crud
- Files: 1

### return_history
- Used by modules: tm_input_operations
- Files: 1

### returns
- Used by modules: tm_input_operations
- Files: 1

### reversal_id
- Used by modules: corrections
- Files: 1

### reversal_status
- Used by modules: tm_input_operations, tm_main
- Files: 2

### reversals
- Used by modules: tm_input_operations, tm_main
- Files: 2

### roles
- Used by modules: users
- Files: 1

### rounded_hours
- Used by modules: cost_management
- Files: 1

### s
- Used by modules: conftest
- Files: 1

### safe_fields
- Used by modules: tm_production_operations, tm_main, tm_configs
- Files: 3

### sales
- Used by modules: masters_crud, material_sales, tm_main, tm_output_operations, test_stock_ledger_and_cost_flow, sku_outbound, app
- Files: 7

### same
- Used by modules: sku_production, traceability
- Files: 2
- Functions using this table:
  - get_next_batch_serial in puvi-backend/puvi-backend-main/utils/traceability.py
  - generate_batch_traceable_code in puvi-backend/puvi-backend-main/utils/traceability.py
  - get_production_summary_report in puvi-backend/puvi-backend-main/modules/sku_production.py

### saved_costs
- Used by modules: cost_management
- Files: 1

### search_fields
- Used by modules: masters_crud
- Files: 1

### searchable_fields
- Used by modules: masters_crud
- Files: 1

### seed
- Used by modules: traceability
- Files: 1
- Functions using this table:
  - get_next_batch_serial in puvi-backend/puvi-backend-main/utils/traceability.py
  - generate_batch_traceable_code in puvi-backend/puvi-backend-main/utils/traceability.py
  - generate_batch_traceable_code_alternative in puvi-backend/puvi-backend-main/utils/traceability.py

### seed_batch_tracking
- Used by modules: traceability
- Files: 1
- Functions using this table:
  - get_next_batch_serial in puvi-backend/puvi-backend-main/utils/traceability.py

### seed_configurations
- Used by modules: masters_crud
- Files: 1

### seed_to_oil
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - get_production_flow in puvi-backend/puvi-backend-main/modules/masters_crud.py

### seed_varieties
- Used by modules: masters_crud
- Files: 1

### seeds
- Used by modules: purchase, masters_crud, batch_production
- Files: 3

### sequence_sync_status
- Used by modules: app
- Files: 1

### serial_number_tracking
- Used by modules: opening_balance, traceability
- Files: 2
- Functions using this table:
  - get_next_serial in puvi-backend/puvi-backend-main/utils/traceability.py
  - close_financial_year in puvi-backend/puvi-backend-main/modules/opening_balance.py

### ses
- Used by modules: traceability
- Files: 1

### set
- Used by modules: opening_balance, sku_production, traceability, sku_outbound
- Files: 4
- Functions using this table:
  - get_next_serial in puvi-backend/puvi-backend-main/utils/traceability.py
  - get_next_batch_serial in puvi-backend/puvi-backend-main/utils/traceability.py
  - configure_system in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - initialize_system in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - create_sku_production in puvi-backend/puvi-backend-main/modules/sku_production.py
  - ... and 1 more

### settings
- Used by modules: config
- Files: 1

### shelf_life_months
- Used by modules: sku_production, sku_management
- Files: 2

### ship_to_locations
- Used by modules: customers, sku_outbound
- Files: 2

### shortfalls
- Used by modules: purchase_corrections, test_auto_deductions, stock_moves
- Files: 3

### size_in_liters
- Used by modules: package_sizes
- Files: 1
- Functions using this table:
  - update_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py

### sku
- Used by modules: tm_output_operations, sku_outbound, system_config, batch_production, material_writeoff
- Files: 59
- Functions using this table:
  - update_sku_production in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - delete_sku_production in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - add_sku_writeoff in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - get_gst_rate_for_sku in puvi-backend/puvi-backend-main/modules/sku_outbound.py
  - get_oil_types in puvi-backend/puvi-backend-main/modules/batch_production.py
  - ... and 1 more

### sku_allocations
- Used by modules: tm_production_operations
- Files: 1

### sku_bom_details
- Used by modules: sku_production, sku_management, db_utils
- Files: 3
- Functions using this table:
  - create_sku_production in puvi-backend/puvi-backend-main/modules/sku_production.py
  - create_production_plan in puvi-backend/puvi-backend-main/modules/sku_production.py
  - delete_sku in puvi-backend/puvi-backend-main/modules/sku_management.py

### sku_bom_master
- Used by modules: sku_production, sku_management, db_utils
- Files: 3
- Functions using this table:
  - create_sku_production in puvi-backend/puvi-backend-main/modules/sku_production.py
  - create_production_plan in puvi-backend/puvi-backend-main/modules/sku_production.py
  - get_sku_master_list in puvi-backend/puvi-backend-main/modules/sku_management.py
  - get_single_sku in puvi-backend/puvi-backend-main/modules/sku_management.py
  - delete_sku in puvi-backend/puvi-backend-main/modules/sku_management.py

### sku_cost_overrides
- Used by modules: sku_production, db_utils
- Files: 2
- Functions using this table:
  - create_sku_production in puvi-backend/puvi-backend-main/modules/sku_production.py

### sku_details
- Used by modules: sku_outbound
- Files: 1

### sku_expiry_tracking
- Used by modules: tm_output_operations, expiry_utils, sku_outbound, sku_production, locations, db_utils
- Files: 6
- Functions using this table:
  - check_near_expiry_items in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - update_expiry_tracking in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - get_fefo_allocation in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - get_expiry_alert_summary in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - update_expiry_tracking_on_transfer in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - ... and 8 more

### sku_inventory
- Used by modules: tm_input_operations, tm_output_operations, test_auto_deductions, expiry_utils, sku_outbound, sku_production, locations, db_utils, material_writeoff
- Files: 9
- Functions using this table:
  - test_packing_takes_oil_bottles_and_labels in puvi-backend/puvi-backend-main/tests/test_auto_deductions.py
  - repair_missing_locations in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - delete_sku_production in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - get_writeoff_for_adjustment in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - get_unified_writeoff_inventory in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - ... and 9 more

### sku_master
- Used by modules: masters_crud, tm_input_operations, tm_output_operations, sku_management, expiry_utils, package_sizes, sku_outbound, app, sku_production, system_config, db_utils, batch_production, material_writeoff, stock_ledger
- Files: 14
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - check_near_expiry_items in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - get_sku_production_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - get_outbound_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - list_sku_productions_with_status in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - ... and 29 more

### sku_material_consumption
- Used by modules: sku_production, tm_output_operations, db_utils
- Files: 3
- Functions using this table:
  - get_sku_production_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - create_sku_production in puvi-backend/puvi-backend-main/modules/sku_production.py
  - get_production_summary_report in puvi-backend/puvi-backend-main/modules/sku_production.py

### sku_mrp_history
- Used by modules: sku_production, sku_management, db_utils
- Files: 3
- Functions using this table:
  - get_mrp_history in puvi-backend/puvi-backend-main/modules/sku_production.py
  - get_current_mrp in puvi-backend/puvi-backend-main/modules/sku_production.py
  - create_sku in puvi-backend/puvi-backend-main/modules/sku_management.py
  - update_sku in puvi-backend/puvi-backend-main/modules/sku_management.py
  - delete_sku in puvi-backend/puvi-backend-main/modules/sku_management.py

### sku_oil_allocation
- Used by modules: tm_output_operations, test_stock_ledger_and_cost_flow, tm_production_operations, sku_production, db_utils, purchase_corrections, tm_configs, cost_flow
- Files: 8
- Functions using this table:
  - _chain in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - _packing_run in puvi-backend/puvi-backend-main/utils/cost_flow.py
  - batch_oil_used in puvi-backend/puvi-backend-main/utils/purchase_corrections.py
  - mark_upstream_boundary_crossed in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - get_sku_production_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - ... and 6 more

### sku_outbound
- Used by modules: tm_output_operations, test_stock_ledger_and_cost_flow, sku_outbound, app, customers, locations
- Files: 6
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - _sell in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - mark_upstream_boundary_crossed in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - check_outbound_dependencies in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - get_outbound_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - ... and 16 more

### sku_outbound_items
- Used by modules: sku_outbound, tm_output_operations, tm_configs, test_stock_ledger_and_cost_flow
- Files: 4
- Functions using this table:
  - _sell in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - mark_upstream_boundary_crossed in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - check_sku_production_dependencies in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - get_outbound_for_edit in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - delete_outbound in puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
  - ... and 7 more

### sku_production
- Used by modules: tm_output_operations, sku_management, test_auto_deductions, test_stock_ledger_and_cost_flow, expiry_utils, sku_outbound, app, sku_production, db_utils, material_writeoff, purchase_corrections, stock_ledger, cost_flow
- Files: 13
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - _chain in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - _sell in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - test_rate_fix_flows_into_blend_and_bottle_cost in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - test_packing_run_with_sales_keeps_its_cost in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - ... and 22 more

### skus
- Used by modules: app, sku_management
- Files: 2

### sludge_details
- Used by modules: material_sales
- Files: 1

### source
- Used by modules: traceability, sku_outbound, blending
- Files: 3
- Functions using this table:
  - generate_blend_traceable_code in puvi-backend/puvi-backend-main/utils/traceability.py
  - create_outbound in puvi-backend/puvi-backend-main/modules/sku_outbound.py
  - create_blend in puvi-backend/puvi-backend-main/modules/blending.py

### source_type
- Used by modules: tm_production_operations
- Files: 1

### special_validations
- Used by modules: masters_common
- Files: 1

### static
- Used by modules: masters_common
- Files: 1
- Functions using this table:
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py

### statistics
- Used by modules: masters_crud, test_live_rows_only, tm_main, writeoff_analytics, app, opening_balance
- Files: 6

### stats
- Used by modules: sku_outbound
- Files: 1

### status
- Used by modules: masters_crud, tm_main, tm_output_operations, tm_input_operations, tm_production_operations, sku_outbound, app, sku_production, opening_balance, tm_configs
- Files: 10
- Functions using this table:
  - update_outbound_status in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### stock_lot_balances
- Used by modules: test_auto_deductions, test_stock_ledger_and_cost_flow, stock_moves, purchase_corrections, stock_ledger, cost_flow
- Files: 6
- Functions using this table:
  - _lot in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - _lot_left in puvi-backend/puvi-backend-main/tests/test_auto_deductions.py
  - _batch_total in puvi-backend/puvi-backend-main/tests/test_auto_deductions.py
  - _batch in puvi-backend/puvi-backend-main/tests/test_auto_deductions.py
  - oil_lot_left in puvi-backend/puvi-backend-main/utils/stock_moves.py
  - ... and 5 more

### stock_movements
- Used by modules: test_auto_deductions, stock_moves, sku_production, stock_ledger, cost_flow
- Files: 5
- Functions using this table:
  - _material_left in puvi-backend/puvi-backend-main/tests/test_auto_deductions.py
  - material_left in puvi-backend/puvi-backend-main/utils/stock_moves.py
  - oil_consumers in puvi-backend/puvi-backend-main/utils/cost_flow.py
  - bottles_sold in puvi-backend/puvi-backend-main/utils/cost_flow.py
  - stock_lots in puvi-backend/puvi-backend-main/modules/stock_ledger.py
  - ... and 2 more

### subcategories
- Used by modules: masters_common, masters_crud, batch_production
- Files: 8
- Functions using this table:
  - get_oil_types in puvi-backend/puvi-backend-main/modules/batch_production.py

### subcategories_master
- Used by modules: masters_crud, sku_outbound, blending, purchase, db_utils, batch_production, masters_common
- Files: 7
- Functions using this table:
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - get_gst_rate_for_sku in puvi-backend/puvi-backend-main/modules/sku_outbound.py
  - get_oil_types in puvi-backend/puvi-backend-main/modules/batch_production.py
  - get_subcategories in puvi-backend/puvi-backend-main/modules/masters_crud.py
  - get_subcategory_details in puvi-backend/puvi-backend-main/modules/masters_crud.py
  - ... and 16 more

### subcategory
- Used by modules: purchase, masters_crud
- Files: 2
- Functions using this table:
  - apply_oil_suggestions in puvi-backend/puvi-backend-main/modules/masters_crud.py
  - create_material in puvi-backend/puvi-backend-main/modules/purchase.py

### subcategory_code
- Used by modules: masters_crud
- Files: 1

### subcategory_name
- Used by modules: blending
- Files: 1
- Functions using this table:
  - get_batches_for_oil_type in puvi-backend/puvi-backend-main/modules/blending.py

### success
- Used by modules: tm_output_operations, auth, test_auto_deductions, test_stock_ledger_and_cost_flow, test_purchase_corrections, cost_management, tm_production_operations, package_sizes, app, sku_production, test_smoke, customers, system_config, masters_crud, material_sales, stock_moves, test_invariants, writeoff_analytics, batch_production, stock_ledger, tm_input_operations, sku_management, expiry_utils, sku_outbound, purchase, users, material_writeoff, opening_balance, purchase_corrections, tm_main, blending, locations
- Files: 32

### suggestions
- Used by modules: masters_crud, tm_main
- Files: 2

### supplier
- Used by modules: traceability
- Files: 1
- Functions using this table:
  - generate_blend_traceable_code in puvi-backend/puvi-backend-main/utils/traceability.py

### suppliers
- Used by modules: test_sign_in_and_roles, tm_input_operations, traceability, opening_balance, test_stock_ledger_and_cost_flow, test_purchase_corrections, test_invariants, purchase, app, sku_production, system_config, db_utils, masters_common, purchase_corrections
- Files: 19
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - _material in puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
  - _material in puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py
  - _purchasable_material in puvi-backend/puvi-backend-main/tests/test_invariants.py
  - _purchase in puvi-backend/puvi-backend-main/tests/test_sign_in_and_roles.py
  - ... and 15 more

### supports_adjustments
- Used by modules: tm_main
- Files: 1

### supports_credentials
- Used by modules: app
- Files: 1

### supports_returns
- Used by modules: tm_main
- Files: 1

### supports_reversals
- Used by modules: tm_main
- Files: 1

### system
- Used by modules: opening_balance
- Files: 3
- Functions using this table:
  - initialize_system in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - close_financial_year in puvi-backend/puvi-backend-main/modules/opening_balance.py

### system_configuration
- Used by modules: app, corrections, db_utils, opening_balance, test_correction_rules
- Files: 5
- Functions using this table:
  - system_info in puvi-backend/puvi-backend-main/app.py
  - test_hard_lock_blocks_everyone in puvi-backend/puvi-backend-main/tests/test_correction_rules.py
  - _config in puvi-backend/puvi-backend-main/utils/corrections.py
  - get_system_status in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - configure_system in puvi-backend/puvi-backend-main/modules/opening_balance.py
  - ... and 4 more

### tags
- Used by modules: masters_common, purchase, db_utils
- Files: 3
- Functions using this table:
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - get_materials in puvi-backend/puvi-backend-main/modules/purchase.py
  - create_material in puvi-backend/puvi-backend-main/modules/purchase.py
  - get_tags in puvi-backend/puvi-backend-main/modules/purchase.py

### tests
- Used by modules: conftest
- Files: 1

### the
- Used by modules: masters_crud, tm_input_operations, traceability, cost_management, stock_moves, test_purchase_corrections, tm_production_operations, test_invariants, blending, sku_production, corrections, db_utils, batch_production, purchase_corrections, conftest, stock_ledger, cost_flow
- Files: 18
- Functions using this table:
  - synchronize_all_sequences in puvi-backend/puvi-backend-main/db_utils.py
  - test_rate_fix_same_month_recomputes_linked_batch_with_unused_oil in puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py
  - _purchasable_material in puvi-backend/puvi-backend-main/tests/test_invariants.py
  - db_url in puvi-backend/puvi-backend-main/tests/conftest.py
  - db in puvi-backend/puvi-backend-main/tests/conftest.py
  - ... and 17 more

### their
- Used by modules: purchase_corrections
- Files: 1
- Functions using this table:
  - apply_rate_rule in puvi-backend/puvi-backend-main/utils/purchase_corrections.py

### this
- Used by modules: purchase_corrections, expiry_utils, traceability
- Files: 3
- Functions using this table:
  - get_next_batch_serial in puvi-backend/puvi-backend-main/utils/traceability.py
  - generate_batch_traceable_code in puvi-backend/puvi-backend-main/utils/traceability.py
  - get_fefo_allocation in puvi-backend/puvi-backend-main/utils/expiry_utils.py
  - apply_rate_rule in puvi-backend/puvi-backend-main/utils/purchase_corrections.py

### time
- Used by modules: batch_production
- Files: 1
- Functions using this table:
  - add_batch in puvi-backend/puvi-backend-main/modules/batch_production.py

### time_costs
- Used by modules: cost_management
- Files: 1

### timestamps
- Used by modules: writeoff_analytics
- Files: 1

### top_reasons
- Used by modules: material_writeoff, writeoff_analytics
- Files: 2

### total_batches
- Used by modules: batch_production
- Files: 1

### total_batches_with_warnings
- Used by modules: cost_management
- Files: 1

### total_blends
- Used by modules: blending
- Files: 1

### total_bottles
- Used by modules: sku_management
- Files: 1

### total_cost_adjustments
- Used by modules: material_sales
- Files: 1

### total_costs
- Used by modules: cost_management
- Files: 1

### total_dependent_records
- Used by modules: masters_common
- Files: 1

### total_elements
- Used by modules: masters_crud, cost_management
- Files: 2

### total_entries
- Used by modules: opening_balance
- Files: 1

### total_events
- Used by modules: writeoff_analytics
- Files: 1

### total_extended_costs
- Used by modules: cost_management
- Files: 1

### total_hours
- Used by modules: cost_management
- Files: 1

### total_issues
- Used by modules: masters_crud
- Files: 1

### total_loss
- Used by modules: material_writeoff, writeoff_analytics
- Files: 2

### total_materials
- Used by modules: masters_crud
- Files: 1

### total_modules
- Used by modules: app
- Files: 1

### total_net_loss
- Used by modules: material_writeoff
- Files: 1

### total_oil_products
- Used by modules: masters_crud
- Files: 1

### total_overrides
- Used by modules: cost_management
- Files: 1

### total_productions
- Used by modules: sku_management
- Files: 1

### total_purchases
- Used by modules: purchase, test_live_rows_only
- Files: 2

### total_sales
- Used by modules: material_sales
- Files: 1

### total_seed_varieties
- Used by modules: masters_crud
- Files: 1

### total_skus
- Used by modules: masters_crud
- Files: 1

### total_transactions
- Used by modules: customers
- Files: 1

### total_units
- Used by modules: sku_outbound
- Files: 1

### total_uses
- Used by modules: masters_crud, cost_management
- Files: 2

### total_writeoffs
- Used by modules: material_writeoff, writeoff_analytics
- Files: 2

### totalsales
- Used by modules: sku_outbound
- Files: 1

### totaltransfers
- Used by modules: sku_outbound
- Files: 1

### traceability
- Used by modules: sku_production
- Files: 1
- Functions using this table:
  - extract_variety_code_from_oil_source in puvi-backend/puvi-backend-main/modules/sku_production.py

### traceable_code
- Used by modules: tm_output_operations
- Files: 1

### traceable_codes
- Used by modules: purchase, test_stock_ledger_and_cost_flow
- Files: 2

### tracking
- Used by modules: sku_outbound
- Files: 1
- Functions using this table:
  - create_outbound in puvi-backend/puvi-backend-main/modules/sku_outbound.py

### tracking_id
- Used by modules: tm_configs
- Files: 1

### transaction
- Used by modules: tm_main
- Files: 7
- Functions using this table:
  - update_transaction in puvi-backend/puvi-backend-main/transaction_management/tm_main.py

### transaction_adjustments
- Used by modules: tm_input_operations
- Files: 1
- Functions using this table:
  - create_adjustment_entry in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
  - get_correction_summary in puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py

### transaction_audit_log
- Used by modules: test_sign_in_and_roles, tm_main, tm_output_operations, tm_input_operations, tm_production_operations, corrections, purchase_corrections, test_correction_rules
- Files: 8
- Functions using this table:
  - test_edit_posts_reversal_plus_new_entry_and_logs_it in puvi-backend/puvi-backend-main/tests/test_correction_rules.py
  - test_database_refuses_a_reasonless_correction_log in puvi-backend/puvi-backend-main/tests/test_correction_rules.py
  - test_accountant_reverses_others_entries_but_does_not_edit_them in puvi-backend/puvi-backend-main/tests/test_sign_in_and_roles.py
  - log_correction in puvi-backend/puvi-backend-main/utils/corrections.py
  - entry_view in puvi-backend/puvi-backend-main/utils/purchase_corrections.py
  - ... and 5 more

### transaction_counts
- Used by modules: opening_balance
- Files: 1

### transaction_management
- Used by modules: app
- Files: 1

### transaction_type
- Used by modules: sku_outbound
- Files: 1

### transactions
- Used by modules: app
- Files: 1

### transport_charges
- Used by modules: purchase, purchase_corrections, tm_configs
- Files: 3

### transport_details
- Used by modules: tm_configs
- Files: 1

### trends
- Used by modules: material_writeoff, writeoff_analytics
- Files: 2

### unique_buyers
- Used by modules: material_sales
- Files: 1

### unique_materials
- Used by modules: material_writeoff, purchase
- Files: 2

### unique_reasons
- Used by modules: material_writeoff
- Files: 1

### unique_suppliers
- Used by modules: purchase
- Files: 1

### units
- Used by modules: system_config
- Files: 1

### unmapped_oil_products
- Used by modules: masters_crud
- Files: 1

### unmapped_seed_varieties
- Used by modules: masters_crud
- Files: 1

### uom
- Used by modules: system_config
- Files: 1
- Functions using this table:
  - get_material_units in puvi-backend/puvi-backend-main/modules/system_config.py

### uom_master
- Used by modules: masters_common, system_config, db_utils
- Files: 3
- Functions using this table:
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - check_dependencies in puvi-backend/puvi-backend-main/modules/masters_common.py
  - validate_master_data in puvi-backend/puvi-backend-main/modules/masters_common.py
  - soft_delete_record in puvi-backend/puvi-backend-main/modules/masters_common.py
  - get_config in puvi-backend/puvi-backend-main/modules/system_config.py
  - ... and 1 more

### update_query
- Used by modules: expiry_utils
- Files: 1
- Functions using this table:
  - update_expiry_tracking in puvi-backend/puvi-backend-main/utils/expiry_utils.py

### updated_fields
- Used by modules: tm_input_operations
- Files: 1

### updates
- Used by modules: masters_crud, package_sizes
- Files: 2

### usage_stats
- Used by modules: masters_crud, cost_management
- Files: 2

### used_in_packing
- Used by modules: stock_ledger
- Files: 1
- Functions using this table:
  - stock_reconcile in puvi-backend/puvi-backend-main/modules/stock_ledger.py

### user
- Used by modules: traceability
- Files: 1
- Functions using this table:
  - generate_batch_code in puvi-backend/puvi-backend-main/utils/traceability.py

### users
- Used by modules: users
- Files: 4

### uses
- Used by modules: stock_ledger, test_stock_ledger_and_cost_flow
- Files: 2

### utils
- Used by modules: tm_output_operations, cost_management, test_stock_ledger_and_cost_flow, test_purchase_corrections, tm_production_operations, app, sku_production, customers, test_sign_in_and_roles, masters_crud, material_sales, writeoff_analytics, batch_production, stock_ledger, test_corrections, tm_input_operations, sku_management, expiry_utils, sku_outbound, purchase, users, material_writeoff, opening_balance, purchase_corrections, cost_flow, test_correction_rules, test_live_rows_only, blending, locations
- Files: 30
- Functions using this table:
  - test_migration_adds_correction_columns_everywhere in puvi-backend/puvi-backend-main/tests/test_corrections.py

### v_writeoff_trends
- Used by modules: writeoff_analytics
- Files: 1
- Functions using this table:
  - get_writeoff_trends in puvi-backend/puvi-backend-main/modules/writeoff_analytics.py

### validation
- Used by modules: package_sizes
- Files: 1
- Functions using this table:
  - validate_package_size in puvi-backend/puvi-backend-main/modules/package_sizes.py

### validation_issues
- Used by modules: masters_crud
- Files: 1

### values
- Used by modules: system_config
- Files: 1

### various
- Used by modules: date_utils
- Files: 1
- Functions using this table:
  - parse_date in puvi-backend/puvi-backend-main/utils/date_utils.py

### view
- Used by modules: writeoff_analytics
- Files: 1
- Functions using this table:
  - get_writeoff_trends in puvi-backend/puvi-backend-main/modules/writeoff_analytics.py

### warnings
- Used by modules: tm_input_operations, cost_management
- Files: 2

### weight
- Used by modules: sku_management
- Files: 1
- Functions using this table:
  - bulk_update_weights in puvi-backend/puvi-backend-main/modules/sku_management.py

### weight_updates
- Used by modules: sku_management
- Files: 1

### with
- Used by modules: masters_crud
- Files: 1
- Functions using this table:
  - update_subcategory in puvi-backend/puvi-backend-main/modules/masters_crud.py

### with_uses
- Used by modules: stock_ledger
- Files: 1

### witness
- Used by modules: writeoff_analytics
- Files: 1

### writeoff_adjustments
- Used by modules: tm_input_operations
- Files: 1

### writeoff_analytics
- Used by modules: writeoff_analytics
- Files: 1

### writeoff_details
- Used by modules: writeoff_analytics
- Files: 1

### writeoff_id
- Used by modules: tm_configs
- Files: 1

### writeoff_impact_tracking
- Used by modules: material_writeoff, writeoff_analytics
- Files: 2
- Functions using this table:
  - get_writeoff_impact in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - get_writeoff_dashboard in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - get_writeoff_impact in puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
  - get_writeoff_dashboard in puvi-backend/puvi-backend-main/modules/writeoff_analytics.py

### writeoff_monthly_summary
- Used by modules: material_writeoff, writeoff_analytics
- Files: 2
- Functions using this table:
  - get_writeoff_trends in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - get_writeoff_trends in puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
  - get_writeoff_dashboard in puvi-backend/puvi-backend-main/modules/writeoff_analytics.py

### writeoff_reasons
- Used by modules: masters_common, writeoff_analytics, system_config, material_writeoff
- Files: 6
- Functions using this table:
  - standardize_select_value in puvi-backend/puvi-backend-main/modules/masters_common.py
  - get_writeoff_reasons in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - get_writeoff_history in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - get_writeoff_dashboard in puvi-backend/puvi-backend-main/modules/material_writeoff.py
  - get_config in puvi-backend/puvi-backend-main/modules/system_config.py
  - ... and 3 more

### writeoffs
- Used by modules: tm_input_operations, tm_main, writeoff_analytics, material_writeoff, opening_balance
- Files: 5

### year_end_closing
- Used by modules: opening_balance, db_utils
- Files: 2
- Functions using this table:
  - close_financial_year in puvi-backend/puvi-backend-main/modules/opening_balance.py

### yes
- Used by modules: purchase_corrections, masters_crud
- Files: 2

### yield_ranges
- Used by modules: db_utils
- Files: 1

### your
- Used by modules: cost_management
- Files: 1
- Functions using this table:
  - redirect_to_masters in puvi-backend/puvi-backend-main/modules/cost_management.py

### ytd_writeoffs
- Used by modules: writeoff_analytics
- Files: 1

