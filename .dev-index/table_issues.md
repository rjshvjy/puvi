# Table Usage Issues

Generated: 2026-12-06 01:17:49.955364

## ⚠️ Orphaned Tables
These tables exist in database but are not used in any code:

- batch_cost_details_backup
- cost_elements_backup
- edit_delete_rules
- purchases_backup

## ❌ Phantom References
These tables are referenced in code but don't exist in database:

- a
  Files: puvi-backend/puvi-backend-main/tests/conftest.py, puvi-backend/puvi-backend-main/utils/date_utils.py, puvi-backend/puvi-backend-main/utils/purchase_corrections.py
- above
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- action
  Files: puvi-backend/puvi-backend-main/utils/purchase_corrections.py
- activecustomers
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- actual
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py
- actual_hours
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- address
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py, puvi-backend/puvi-backend-main/modules/customers.py, puvi-backend/puvi-backend-main/modules/locations.py
- adjustable_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- adjustment_options
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- adjustments
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- age_days
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py
- alerts
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- allocation_id
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- allocations
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/tests/test_auto_deductions.py, puvi-backend/puvi-backend-main/utils/expiry_utils.py and 5 more
- allow_backdated_entries
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py
- allow_headers
  Files: puvi-backend/puvi-backend-main/app.py
- an
  Files: puvi-backend/puvi-backend-main/modules/customers.py, puvi-backend/puvi-backend-main/modules/locations.py, puvi-backend/puvi-backend-main/modules/sku_management.py and 1 more
- any
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- app
  Files: puvi-backend/puvi-backend-main/wsgi.py, puvi-backend/puvi-backend-main/tests/test_smoke.py, puvi-backend/puvi-backend-main/tests/conftest.py
- april
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- args
  Files: puvi-backend/puvi-backend-main/modules/customers.py, puvi-backend/puvi-backend-main/modules/locations.py
- assert
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py
- at
  Files: puvi-backend/puvi-backend-main/tests/test_auto_deductions.py
- audit
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- available
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- available_batches
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- available_oil_types
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- available_types
  Files: puvi-backend/puvi-backend-main/modules/blending.py
- base
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- batch_activities
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- batch_details
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- batch_ids
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- batches
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/tests/test_auto_deductions.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py and 7 more
- batches_with_warnings
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- billed_hours
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- blend
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py, puvi-frontend/puvi-frontend-main/src/index.js
- blend_components
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- blend_ids
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- blends
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py and 1 more
- bom_categories
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- boss
  Files: puvi-backend/puvi-backend-main/tests/test_sign_in_and_roles.py
- bottle_types
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- bottles
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/system_config.py
- byproduct_types
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py, puvi-frontend/puvi-frontend-main/src/services/api/index.js
- byproduct_writeoffs
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py
- byproducts
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py
- cake_details
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py
- cake_sales
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- calculate_writeoff_impact
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- cancelled
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- capabilities
  Files: puvi-backend/puvi-backend-main/modules/locations.py
- caps
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- cascade_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- categories
  Files: puvi-backend/puvi-backend-main/utils/purchase_corrections.py, puvi-backend/puvi-backend-main/modules/masters_common.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py and 7 more
- changes
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- check_batch_dependencies
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- check_blend_dependencies
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- check_oil_cake_sale_dependencies
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- check_outbound_dependencies
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- check_purchase_dependencies
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- check_sku_production_dependencies
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- closed
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- coalesce
  Files: puvi-backend/puvi-backend-main/utils/stock_moves.py
- codes
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- completed
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py
- completed_with_errors
  Files: puvi-backend/puvi-backend-main/app.py
- component_id
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- components
  Files: puvi-backend/puvi-backend-main/tests/test_auto_deductions.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py and 1 more
- config
  Files: puvi-backend/puvi-backend-main/db_utils.py, puvi-frontend/puvi-frontend-main/src/services/configService.js, puvi-frontend/puvi-frontend-main/src/services/api/index.js and 20 more
- configuration_status
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- configurations
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py
- configured_materials
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- correction_capabilities
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- correction_edit_window_hours
  Files: puvi-backend/puvi-backend-main/utils/corrections.py
- correction_methods
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- correction_options
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- correction_status
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- corrections
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- cos
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- cost
  Files: puvi-backend/puvi-backend-main/modules/package_sizes.py, puvi-backend/puvi-backend-main/modules/cost_management.py
- cost_details
  Files: puvi-backend/puvi-backend-main/tests/test_auto_deductions.py, puvi-backend/puvi-backend-main/modules/batch_production.py
- cost_element_usage_stats
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- cost_elements
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py, puvi-backend/puvi-backend-main/modules/batch_production.py, puvi-backend/puvi-backend-main/modules/system_config.py and 21 more
- costcapture
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- costs
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py, puvi-backend/puvi-backend-main/modules/cost_management.py
- created_at
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- csv
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- current
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- current_date
  Files: puvi-backend/puvi-backend-main/utils/expiry_utils.py, puvi-backend/puvi-backend-main/modules/sku_production.py
- database
  Files: puvi-backend/puvi-backend-main/utils/traceability.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py, puvi-backend/puvi-backend-main/modules/masters_common.py and 6 more
- date
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- datetime
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/inventory_utils.py, puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py and 23 more
- dateutil
  Files: puvi-backend/puvi-backend-main/utils/expiry_utils.py
- days
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py, puvi-backend/puvi-backend-main/modules/cost_management.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- db_utils
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py and 22 more
- decimal
  Files: puvi-backend/puvi-backend-main/inventory_utils.py, puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py and 27 more
- decimal_places
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- dedicated
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py
- delivery_location_type
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- delivery_notes
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- density_values
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- dependants
  Files: puvi-backend/puvi-backend-main/utils/purchase_corrections.py, puvi-backend/puvi-backend-main/modules/purchase_corrections.py
- dependencies
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py, puvi-backend/puvi-backend-main/modules/masters_common.py and 3 more
- dependency_details
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- details
  Files: puvi-backend/puvi-backend-main/modules/locations.py
- display
  Files: puvi-backend/puvi-backend-main/modules/package_sizes.py
- drying_loss
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py, puvi-backend/puvi-backend-main/modules/batch_production.py
- edit_status
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- editable_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- either
  Files: puvi-backend/puvi-backend-main/utils/purchase_corrections.py
- endpoints
  Files: puvi-backend/puvi-backend-main/app.py
- entries
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py
- error_details
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py
- errors
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/db_utils.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py and 5 more
- every
  Files: puvi-backend/puvi-backend-main/utils/cost_flow.py
- existing
  Files: puvi-backend/puvi-backend-main/inventory_utils.py, puvi-backend/puvi-backend-main/utils/traceability.py, puvi-backend/puvi-backend-main/utils/expiry_utils.py and 5 more
- expiry
  Files: puvi-backend/puvi-backend-main/utils/expiry_utils.py, puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/modules/sku_outbound.py
- expiry_details
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- expiry_status
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py, puvi-backend/puvi-backend-main/modules/sku_outbound.py
- expiry_tracking_status
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- expose_headers
  Files: puvi-backend/puvi-backend-main/app.py
- extended_costs
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py, puvi-backend/puvi-backend-main/modules/batch_production.py, puvi-backend/puvi-backend-main/modules/cost_management.py
- failed_updates
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- features
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- fictitious
  Files: puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py, puvi-backend/puvi-backend-main/tests/test_sign_in_and_roles.py, puvi-backend/puvi-backend-main/utils/corrections.py
- fields
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- finished_products
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py
- first
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py, puvi-backend/puvi-backend-main/modules/purchase.py
- fixed_sequences
  Files: puvi-backend/puvi-backend-main/db_utils.py
- flask
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/utils/auth.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py and 22 more
- flask_cors
  Files: puvi-backend/puvi-backend-main/app.py
- for
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py
- from_history
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- frontend
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py, puvi-backend/puvi-backend-main/modules/batch_production.py
- global
  Files: puvi-backend/puvi-backend-main/app.py
- gns
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- grouped_batches
  Files: puvi-backend/puvi-backend-main/modules/blending.py
- gst
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- gst_rates
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- gst_status
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- gunny_bags
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py
- handling_charges
  Files: puvi-backend/puvi-backend-main/utils/purchase_corrections.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/modules/purchase.py
- has_dependencies
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py and 3 more
- has_items
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- has_transactions
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py
- has_warnings
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- high_confidence_suggestions
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- hours
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- html
  Files: puvi-backend/puvi-backend-main/utils/date_utils.py
- if
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- immutable_allocation_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- immutable_component_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- immutable_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- immutable_item_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- impact
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- in
  Files: puvi-backend/puvi-backend-main/modules/package_sizes.py, puvi-backend/puvi-backend-main/modules/sku_management.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- include_dependencies
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- inclusive
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- invariants
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py, puvi-backend/puvi-backend-main/tests/test_invariants.py
- inventory_items
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py
- inventory_utils
  Files: puvi-backend/puvi-backend-main/modules/purchase.py
- invoice_exists
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- is
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py
- issues
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- it
  Files: puvi-backend/puvi-backend-main/utils/purchase_corrections.py, puvi-backend/puvi-backend-main/modules/blending.py
- item_id
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- item_validations
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- items
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py, puvi-backend/puvi-backend-main/tests/test_invariants.py and 11 more
- its
  Files: puvi-backend/puvi-backend-main/utils/cost_flow.py, puvi-backend/puvi-backend-main/utils/corrections.py
- javascript
  Files: puvi-backend/puvi-backend-main/utils/validation.py
- json_populate_recordset
  Files: puvi-backend/puvi-backend-main/tests/conftest.py
- json_sort_keys
  Files: puvi-backend/puvi-backend-main/app.py
- kept
  Files: puvi-backend/puvi-backend-main/modules/stock_ledger.py
- keywords
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py, puvi-backend/puvi-backend-main/modules/system_config.py
- labels
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- labor_rates
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- last_batch_rates
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py
- last_updated
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- ledger
  Files: puvi-backend/puvi-backend-main/modules/stock_ledger.py
- list_batches_with_status
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- list_blends_with_status
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- list_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- list_oil_cake_sales_with_status
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- list_outbounds_with_status
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- list_sku_productions_with_status
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- litres
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py
- loading_charges
  Files: puvi-backend/puvi-backend-main/utils/purchase_corrections.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- location
  Files: puvi-backend/puvi-backend-main/utils/expiry_utils.py, puvi-backend/puvi-backend-main/modules/sku_outbound.py, puvi-backend/puvi-backend-main/modules/locations.py
- locations
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/modules/sku_outbound.py, puvi-backend/puvi-backend-main/modules/locations.py and 8 more
- logistics_costs
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- low_confidence_suggestions
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- mapped_materials
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- margin_analysis
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- master_types
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- masters
  Files: puvi-backend/puvi-backend-main/app.py, puvi-frontend/puvi-frontend-main/src/index.js, puvi-frontend/puvi-frontend-main/src/index.js and 48 more
- masters_common
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- material
  Files: puvi-backend/puvi-backend-main/utils/stock_moves.py, puvi-backend/puvi-backend-main/modules/batch_production.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- material_categories
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py, puvi-backend/puvi-backend-main/modules/system_config.py
- material_details
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- material_name
  Files: puvi-backend/puvi-backend-main/modules/purchase.py
- material_requirements
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- material_sales
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py
- medium_confidence_suggestions
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- methods
  Files: puvi-backend/puvi-backend-main/app.py
- migrations
  Files: puvi-backend/puvi-backend-main/tests/conftest.py
- mismatches
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/modules/stock_ledger.py
- missing_activities
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- missing_costs
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- mixed_oil_types
  Files: puvi-backend/puvi-backend-main/modules/blending.py
- modules
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py and 4 more
- month_writeoffs
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- monthly
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py
- movements
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- mrp
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- mrp_history
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- multiple
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py
- mus
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- net
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py
- net_loss
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py and 1 more
- new_location_id
  Files: puvi-backend/puvi-backend-main/utils/expiry_utils.py
- new_values
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- newest
  Files: puvi-backend/puvi-backend-main/utils/stock_moves.py
- nos
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py
- notes
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py and 11 more
- numbers
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py
- oil
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py and 8 more
- oil_allocations
  Files: puvi-backend/puvi-backend-main/tests/test_auto_deductions.py, puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/modules/sku_production.py
- oil_cake_rate_master
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py
- oil_products
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- oil_sources
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- oil_subcategory
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- oil_to_product
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- oil_types
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/batch_production.py and 4 more
- oil_used_liters
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- oils
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/tests/test_auto_deductions.py, puvi-backend/puvi-backend-main/modules/stock_ledger.py
- old_values
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- oldest_stock_days
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py
- opening
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py
- operation
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/modules/customers.py, puvi-backend/puvi-backend-main/modules/locations.py
- options
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/utils/auth.py, puvi-backend/puvi-backend-main/modules/masters_common.py and 2 more
- origins
  Files: puvi-backend/puvi-backend-main/app.py
- orphaned_oil_types
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- outbound
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- outbound_id
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- outbound_item_id
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- outbound_items
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- outbound_transactions
  Files: puvi-backend/puvi-backend-main/modules/locations.py
- outbounds
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py and 1 more
- outsourced
  Files: puvi-backend/puvi-backend-main/modules/blending.py
- overdrawn_lots
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/modules/stock_ledger.py
- ownership
  Files: puvi-backend/puvi-backend-main/modules/locations.py
- package
  Files: puvi-backend/puvi-backend-main/modules/package_sizes.py, puvi-backend/puvi-backend-main/modules/sku_management.py
- package_sizes
  Files: puvi-backend/puvi-backend-main/modules/package_sizes.py, puvi-backend/puvi-backend-main/modules/system_config.py
- packaged
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py
- packing_costs
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- packing_loss
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- pages
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- parameters
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py, puvi-backend/puvi-backend-main/modules/cost_management.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- pathlib
  Files: puvi-backend/puvi-backend-main/tests/conftest.py
- payment_notes
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- payment_status
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- payment_terms
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- pendingdeliveries
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- permissions
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- pool
  Files: puvi-backend/puvi-backend-main/utils/stock_moves.py
- prev_month_writeoffs
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- previous
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- process_loss
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- product
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- product_details
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- production
  Files: puvi-backend/puvi-backend-main/utils/expiry_utils.py
- production_date
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py
- production_details
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- production_stats
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py
- productions
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py and 2 more
- public
  Files: puvi-backend/puvi-backend-main/tests/conftest.py, puvi-backend/puvi-backend-main/utils/corrections.py
- purchase_corrections
  Files: puvi-backend/puvi-backend-main/modules/purchase_corrections.py
- purchase_ids
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- puvi
  Files: puvi-backend/puvi-backend-main/utils/auth.py
- quantity_needed
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- quantity_or_hours
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- query
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py and 6 more
- r
  Files: puvi-backend/puvi-backend-main/app.py
- rate
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- rate_master
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py
- rates
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py, puvi-backend/puvi-backend-main/modules/system_config.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- readonly_fields
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py
- reasons
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/system_config.py
- recent
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py
- recent_writeoffs
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- recommendations
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- record
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- record_status
  Files: puvi-backend/puvi-backend-main/tests/test_correction_rules.py, puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py, puvi-backend/puvi-backend-main/tests/test_corrections.py and 2 more
- records
  Files: puvi-backend/puvi-backend-main/utils/expiry_utils.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- reference_documents
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- remaining
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/sku_outbound.py
- remarks
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- replaces
  Files: puvi-backend/puvi-backend-main/tests/test_correction_rules.py, puvi-backend/puvi-backend-main/tests/test_corrections.py, puvi-backend/puvi-backend-main/utils/corrections.py and 1 more
- report_period_days
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- request
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py, puvi-backend/puvi-backend-main/modules/opening_balance.py and 1 more
- required_elements
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- results
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- return_history
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- returns
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- reversal_id
  Files: puvi-backend/puvi-backend-main/utils/corrections.py
- reversal_status
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- reversals
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- roles
  Files: puvi-backend/puvi-backend-main/modules/users.py
- rounded_hours
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- s
  Files: puvi-backend/puvi-backend-main/tests/conftest.py
- safe_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- sales
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py and 4 more
- same
  Files: puvi-backend/puvi-backend-main/utils/traceability.py, puvi-backend/puvi-backend-main/modules/sku_production.py
- saved_costs
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- search_fields
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- searchable_fields
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- seed
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- seed_configurations
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- seed_to_oil
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- seed_varieties
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- seeds
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py, puvi-backend/puvi-backend-main/modules/masters_crud.py, puvi-backend/puvi-backend-main/modules/purchase.py
- sequence_sync_status
  Files: puvi-backend/puvi-backend-main/app.py
- ses
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- set
  Files: puvi-backend/puvi-backend-main/utils/traceability.py, puvi-backend/puvi-backend-main/modules/opening_balance.py, puvi-backend/puvi-backend-main/modules/sku_production.py and 1 more
- settings
  Files: puvi-backend/puvi-backend-main/config.py
- shelf_life_months
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py, puvi-backend/puvi-backend-main/modules/sku_management.py
- ship_to_locations
  Files: puvi-backend/puvi-backend-main/modules/customers.py, puvi-backend/puvi-backend-main/modules/sku_outbound.py
- shortfalls
  Files: puvi-backend/puvi-backend-main/tests/test_auto_deductions.py, puvi-backend/puvi-backend-main/utils/stock_moves.py, puvi-backend/puvi-backend-main/modules/purchase_corrections.py
- size_in_liters
  Files: puvi-backend/puvi-backend-main/modules/package_sizes.py
- sku
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/sku_outbound.py and 56 more
- sku_allocations
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- sku_details
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- skus
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/modules/sku_management.py
- sludge_details
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py
- source
  Files: puvi-backend/puvi-backend-main/utils/traceability.py, puvi-backend/puvi-backend-main/modules/sku_outbound.py, puvi-backend/puvi-backend-main/modules/blending.py
- source_type
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_production_operations.py
- special_validations
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py
- static
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py
- statistics
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/tests/test_live_rows_only.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py and 3 more
- stats
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- status
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py and 7 more
- stock_lot_balances
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/tests/test_auto_deductions.py, puvi-backend/puvi-backend-main/utils/stock_moves.py and 3 more
- stock_movements
  Files: puvi-backend/puvi-backend-main/tests/test_auto_deductions.py, puvi-backend/puvi-backend-main/utils/stock_moves.py, puvi-backend/puvi-backend-main/utils/cost_flow.py and 2 more
- subcategories
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py, puvi-backend/puvi-backend-main/modules/batch_production.py, puvi-backend/puvi-backend-main/modules/masters_crud.py and 5 more
- subcategory
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py, puvi-backend/puvi-backend-main/modules/purchase.py
- subcategory_code
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- subcategory_name
  Files: puvi-backend/puvi-backend-main/modules/blending.py
- success
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py and 29 more
- suggestions
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- supplier
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- supports_adjustments
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- supports_credentials
  Files: puvi-backend/puvi-backend-main/app.py
- supports_returns
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- supports_reversals
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py
- system
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py, puvi-frontend/puvi-frontend-main/src/index.js, puvi-frontend/puvi-frontend-main/src/index.js
- tests
  Files: puvi-backend/puvi-backend-main/tests/conftest.py
- the
  Files: puvi-backend/puvi-backend-main/db_utils.py, puvi-backend/puvi-backend-main/tests/test_purchase_corrections.py, puvi-backend/puvi-backend-main/tests/test_invariants.py and 15 more
- their
  Files: puvi-backend/puvi-backend-main/utils/purchase_corrections.py
- this
  Files: puvi-backend/puvi-backend-main/utils/traceability.py, puvi-backend/puvi-backend-main/utils/expiry_utils.py, puvi-backend/puvi-backend-main/utils/purchase_corrections.py
- time
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py
- time_costs
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- timestamps
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- top_reasons
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- total_batches
  Files: puvi-backend/puvi-backend-main/modules/batch_production.py
- total_batches_with_warnings
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- total_blends
  Files: puvi-backend/puvi-backend-main/modules/blending.py
- total_bottles
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py
- total_cost_adjustments
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py
- total_costs
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- total_dependent_records
  Files: puvi-backend/puvi-backend-main/modules/masters_common.py
- total_elements
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- total_entries
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py
- total_events
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- total_extended_costs
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- total_hours
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- total_issues
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- total_loss
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- total_materials
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- total_modules
  Files: puvi-backend/puvi-backend-main/app.py
- total_net_loss
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py
- total_oil_products
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- total_overrides
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- total_productions
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py
- total_purchases
  Files: puvi-backend/puvi-backend-main/tests/test_live_rows_only.py, puvi-backend/puvi-backend-main/modules/purchase.py
- total_sales
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py
- total_seed_varieties
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- total_skus
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- total_transactions
  Files: puvi-backend/puvi-backend-main/modules/customers.py
- total_units
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- total_uses
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- total_writeoffs
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- totalsales
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- totaltransfers
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- traceability
  Files: puvi-backend/puvi-backend-main/modules/sku_production.py
- traceable_code
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_output_operations.py
- traceable_codes
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/modules/purchase.py
- tracking
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- tracking_id
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- transaction
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-frontend/puvi-frontend-main/src/modules/TransactionManager/index.js, puvi-frontend/puvi-frontend-main/src/modules/TransactionManager/index.js and 4 more
- transaction_counts
  Files: puvi-backend/puvi-backend-main/modules/opening_balance.py
- transaction_management
  Files: puvi-backend/puvi-backend-main/app.py
- transaction_type
  Files: puvi-backend/puvi-backend-main/modules/sku_outbound.py
- transactions
  Files: puvi-backend/puvi-backend-main/app.py
- transport_charges
  Files: puvi-backend/puvi-backend-main/utils/purchase_corrections.py, puvi-backend/puvi-backend-main/transaction_management/tm_configs.py, puvi-backend/puvi-backend-main/modules/purchase.py
- transport_details
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- trends
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- unique_buyers
  Files: puvi-backend/puvi-backend-main/modules/material_sales.py
- unique_materials
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py, puvi-backend/puvi-backend-main/modules/purchase.py
- unique_reasons
  Files: puvi-backend/puvi-backend-main/modules/material_writeoff.py
- unique_suppliers
  Files: puvi-backend/puvi-backend-main/modules/purchase.py
- units
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- unmapped_oil_products
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- unmapped_seed_varieties
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- uom
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- update_query
  Files: puvi-backend/puvi-backend-main/utils/expiry_utils.py
- updated_fields
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- updates
  Files: puvi-backend/puvi-backend-main/modules/package_sizes.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- usage_stats
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py, puvi-backend/puvi-backend-main/modules/masters_crud.py
- used_in_packing
  Files: puvi-backend/puvi-backend-main/modules/stock_ledger.py
- user
  Files: puvi-backend/puvi-backend-main/utils/traceability.py
- users
  Files: puvi-backend/puvi-backend-main/modules/users.py, puvi-frontend/puvi-frontend-main/src/modules/Users/index.js, puvi-frontend/puvi-frontend-main/src/modules/Users/index.js and 1 more
- uses
  Files: puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/modules/stock_ledger.py
- utils
  Files: puvi-backend/puvi-backend-main/app.py, puvi-backend/puvi-backend-main/tests/test_stock_ledger_and_cost_flow.py, puvi-backend/puvi-backend-main/tests/test_correction_rules.py and 27 more
- v_writeoff_trends
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- validation
  Files: puvi-backend/puvi-backend-main/modules/package_sizes.py
- validation_issues
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- values
  Files: puvi-backend/puvi-backend-main/modules/system_config.py
- various
  Files: puvi-backend/puvi-backend-main/utils/date_utils.py
- view
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- warnings
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py, puvi-backend/puvi-backend-main/modules/cost_management.py
- weight
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py
- weight_updates
  Files: puvi-backend/puvi-backend-main/modules/sku_management.py
- with
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py
- with_uses
  Files: puvi-backend/puvi-backend-main/modules/stock_ledger.py
- witness
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- writeoff_adjustments
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py
- writeoff_analytics
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- writeoff_details
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
- writeoff_id
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_configs.py
- writeoffs
  Files: puvi-backend/puvi-backend-main/transaction_management/tm_main.py, puvi-backend/puvi-backend-main/transaction_management/tm_input_operations.py, puvi-backend/puvi-backend-main/modules/material_writeoff.py and 2 more
- yes
  Files: puvi-backend/puvi-backend-main/modules/masters_crud.py, puvi-backend/puvi-backend-main/modules/purchase_corrections.py
- your
  Files: puvi-backend/puvi-backend-main/modules/cost_management.py
- ytd_writeoffs
  Files: puvi-backend/puvi-backend-main/modules/writeoff_analytics.py
