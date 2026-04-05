# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_04_182000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "actual_outbounds", force: :cascade do |t|
    t.datetime "actual_outbound_date", null: false
    t.string "actual_outbound_no", null: false
    t.bigint "carrier_id"
    t.bigint "confirmed_by_id"
    t.datetime "created_at", null: false
    t.string "gate_no"
    t.datetime "gate_out_date"
    t.bigint "outbound_order_id", null: false
    t.text "remarks"
    t.datetime "updated_at", null: false
    t.index ["actual_outbound_no"], name: "index_actual_outbounds_on_actual_outbound_no", unique: true
    t.index ["carrier_id"], name: "index_actual_outbounds_on_carrier_id"
    t.index ["confirmed_by_id"], name: "index_actual_outbounds_on_confirmed_by_id"
    t.index ["outbound_order_id"], name: "index_actual_outbounds_on_outbound_order_id"
  end

  create_table "api_request_logs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "endpoint", null: false
    t.string "request_method", null: false
    t.jsonb "request_payload"
    t.datetime "requested_at", null: false
    t.jsonb "response_body"
    t.integer "response_code"
    t.string "source_system", null: false
    t.datetime "updated_at", null: false
    t.index ["source_system", "requested_at"], name: "index_api_request_logs_on_source_system_and_requested_at"
  end

  create_table "approval_flows", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.string "document_type", null: false
    t.string "module_code", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["module_code", "document_type"], name: "index_approval_flows_on_module_code_and_document_type", unique: true
  end

  create_table "approval_logs", force: :cascade do |t|
    t.datetime "acted_at", null: false
    t.bigint "acted_by_id"
    t.string "action", null: false
    t.bigint "approval_flow_id"
    t.datetime "created_at", null: false
    t.bigint "document_id", null: false
    t.string "document_type", null: false
    t.text "remarks"
    t.integer "step_no"
    t.datetime "updated_at", null: false
    t.index ["acted_by_id"], name: "index_approval_logs_on_acted_by_id"
    t.index ["approval_flow_id"], name: "index_approval_logs_on_approval_flow_id"
    t.index ["document_type", "document_id"], name: "index_approval_logs_on_document_type_and_document_id"
  end

  create_table "approval_steps", force: :cascade do |t|
    t.string "action_type", default: "approve", null: false
    t.boolean "active", default: true, null: false
    t.bigint "approval_flow_id", null: false
    t.datetime "created_at", null: false
    t.boolean "required_flag", default: true, null: false
    t.string "role_code", null: false
    t.integer "step_no", null: false
    t.datetime "updated_at", null: false
    t.index ["approval_flow_id", "step_no"], name: "index_approval_steps_on_approval_flow_id_and_step_no", unique: true
    t.index ["approval_flow_id"], name: "index_approval_steps_on_approval_flow_id"
  end

  create_table "attachments", force: :cascade do |t|
    t.bigint "attachable_id", null: false
    t.string "attachable_type", null: false
    t.string "category", null: false
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "file_name", null: false
    t.string "file_path", null: false
    t.bigint "file_size"
    t.datetime "updated_at", null: false
    t.datetime "uploaded_at", null: false
    t.bigint "uploaded_by_id", null: false
    t.string "uuid", limit: 36, null: false
    t.index ["attachable_type", "attachable_id"], name: "index_attachments_on_attachable_type_and_attachable_id"
    t.index ["uploaded_by_id"], name: "index_attachments_on_uploaded_by_id"
    t.index ["uuid"], name: "index_attachments_on_uuid", unique: true
  end

  create_table "audit_logs", force: :cascade do |t|
    t.string "action", null: false
    t.bigint "auditable_id", null: false
    t.string "auditable_type", null: false
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.jsonb "new_values_json"
    t.jsonb "old_values_json"
    t.text "user_agent"
    t.bigint "user_id"
    t.index ["auditable_type", "auditable_id"], name: "index_audit_logs_on_auditable_type_and_auditable_id"
    t.index ["user_id"], name: "index_audit_logs_on_user_id"
  end

  create_table "bastk_batches", force: :cascade do |t|
    t.string "bastk_batch_no", null: false
    t.datetime "created_at", null: false
    t.bigint "outbound_order_id", null: false
    t.integer "print_count", default: 0, null: false
    t.datetime "printed_at"
    t.bigint "printed_by_id"
    t.datetime "updated_at", null: false
    t.index ["bastk_batch_no"], name: "index_bastk_batches_on_bastk_batch_no", unique: true
    t.index ["outbound_order_id"], name: "index_bastk_batches_on_outbound_order_id"
    t.index ["printed_by_id"], name: "index_bastk_batches_on_printed_by_id"
  end

  create_table "bastk_items", force: :cascade do |t|
    t.bigint "bastk_batch_id", null: false
    t.datetime "created_at", null: false
    t.boolean "signed_flag", default: false, null: false
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.string "vin", null: false
    t.index ["bastk_batch_id"], name: "index_bastk_items_on_bastk_batch_id"
    t.index ["vehicle_id"], name: "index_bastk_items_on_vehicle_id"
  end

  create_table "car_carriers", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.string "contact_person"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name", null: false
    t.string "phone"
    t.bigint "supplier_id"
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_car_carriers_on_code", unique: true
    t.index ["supplier_id"], name: "index_car_carriers_on_supplier_id"
  end

  create_table "carrier_confirmations", force: :cascade do |t|
    t.bigint "carrier_id", null: false
    t.string "confirm_status", default: "pending", null: false
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.text "note"
    t.bigint "outbound_order_id", null: false
    t.datetime "updated_at", null: false
    t.index ["carrier_id"], name: "index_carrier_confirmations_on_carrier_id"
    t.index ["outbound_order_id"], name: "index_carrier_confirmations_on_outbound_order_id"
  end

  create_table "carrier_invoice_headers", force: :cascade do |t|
    t.datetime "approved_at"
    t.bigint "approved_by"
    t.bigint "carrier_id", null: false
    t.datetime "created_at", null: false
    t.string "fssc_no"
    t.date "invoice_date", null: false
    t.string "invoice_no", null: false
    t.string "payment_status", default: "submitted", null: false
    t.string "status", default: "draft", null: false
    t.bigint "submitted_by_id"
    t.decimal "tax_base_amount", precision: 18, scale: 2, default: "0.0", null: false
    t.decimal "total_amount", precision: 18, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.decimal "vat_amount", precision: 18, scale: 2, default: "0.0", null: false
    t.decimal "withholding_amount", precision: 18, scale: 2, default: "0.0", null: false
    t.index ["carrier_id"], name: "index_carrier_invoice_headers_on_carrier_id"
    t.index ["invoice_no"], name: "index_carrier_invoice_headers_on_invoice_no", unique: true
    t.index ["submitted_by_id"], name: "index_carrier_invoice_headers_on_submitted_by_id"
  end

  create_table "carrier_invoice_items", force: :cascade do |t|
    t.bigint "carrier_invoice_header_id", null: false
    t.datetime "created_at", null: false
    t.bigint "dealer_id"
    t.bigint "outbound_order_id"
    t.text "remarks"
    t.decimal "shipping_fee", precision: 18, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.string "vin", null: false
    t.index ["carrier_invoice_header_id"], name: "index_carrier_invoice_items_on_carrier_invoice_header_id"
    t.index ["dealer_id"], name: "index_carrier_invoice_items_on_dealer_id"
    t.index ["outbound_order_id"], name: "index_carrier_invoice_items_on_outbound_order_id"
    t.index ["vehicle_id"], name: "index_carrier_invoice_items_on_vehicle_id"
  end

  create_table "carriers", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.text "address"
    t.string "carrier_code", limit: 40, null: false
    t.string "carrier_name", limit: 120, null: false
    t.string "carrier_type", limit: 30, default: "car_carrier", null: false
    t.string "contact_person"
    t.datetime "created_at", null: false
    t.string "email", limit: 120
    t.string "phone", limit: 50
    t.string "status", limit: 20, default: "active", null: false
    t.string "tax_no"
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36
    t.index ["tenant_id", "carrier_code"], name: "index_carriers_on_tenant_id_and_carrier_code", unique: true
    t.index ["tenant_id"], name: "index_carriers_on_tenant_id"
    t.index ["uuid"], name: "index_carriers_on_uuid", unique: true
  end

  create_table "cripple_products", force: :cascade do |t|
    t.string "case_mark_no"
    t.datetime "created_at", null: false
    t.bigint "part_id", null: false
    t.bigint "production_return_item_id"
    t.decimal "qty", precision: 18, scale: 4, default: "0.0", null: false
    t.bigint "reason_code_id", null: false
    t.bigint "receipt_item_id"
    t.string "record_no", null: false
    t.datetime "recorded_at", null: false
    t.bigint "recorded_by_id"
    t.text "remarks"
    t.datetime "updated_at", null: false
    t.index ["part_id"], name: "index_cripple_products_on_part_id"
    t.index ["production_return_item_id"], name: "index_cripple_products_on_production_return_item_id"
    t.index ["reason_code_id"], name: "index_cripple_products_on_reason_code_id"
    t.index ["receipt_item_id"], name: "index_cripple_products_on_receipt_item_id"
    t.index ["record_no"], name: "index_cripple_products_on_record_no", unique: true
    t.index ["recorded_by_id"], name: "index_cripple_products_on_recorded_by_id"
  end

  create_table "cycle_count_items", force: :cascade do |t|
    t.decimal "count_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.bigint "counted_by_id"
    t.decimal "counted_qty", precision: 18, scale: 4
    t.datetime "created_at", null: false
    t.bigint "cycle_count_id", null: false
    t.bigint "inventory_id", null: false
    t.boolean "recount_flag", default: false, null: false
    t.string "status", default: "match", null: false
    t.decimal "system_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.decimal "variance_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.index ["counted_by_id"], name: "index_cycle_count_items_on_counted_by_id"
    t.index ["cycle_count_id"], name: "index_cycle_count_items_on_cycle_count_id"
    t.index ["inventory_id"], name: "index_cycle_count_items_on_inventory_id"
  end

  create_table "cycle_counts", force: :cascade do |t|
    t.date "count_date"
    t.string "count_no", null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.date "schedule_date", null: false
    t.bigint "scope_ref_id"
    t.string "scope_type", null: false
    t.string "status", default: "scheduled", null: false
    t.datetime "updated_at", null: false
    t.bigint "warehouse_id", null: false
    t.index ["count_no"], name: "index_cycle_counts_on_count_no", unique: true
    t.index ["created_by_id"], name: "index_cycle_counts_on_created_by_id"
    t.index ["warehouse_id"], name: "index_cycle_counts_on_warehouse_id"
  end

  create_table "damage_types", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.string "severity_default"
    t.string "severity_level"
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_damage_types_on_code", unique: true
  end

  create_table "dealers", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.text "address"
    t.string "city"
    t.string "code"
    t.datetime "created_at", null: false
    t.string "dealer_code", limit: 40, null: false
    t.string "dealer_name", limit: 120, null: false
    t.string "email", limit: 120
    t.string "name"
    t.string "phone", limit: 50
    t.string "province"
    t.string "status", limit: 20, default: "active", null: false
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36
    t.index ["tenant_id", "dealer_code"], name: "index_dealers_on_tenant_id_and_dealer_code", unique: true
    t.index ["tenant_id"], name: "index_dealers_on_tenant_id"
    t.index ["uuid"], name: "index_dealers_on_uuid", unique: true
  end

  create_table "delivery_orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "delivery_order_no", null: false
    t.date "issue_date", null: false
    t.bigint "outbound_order_id", null: false
    t.datetime "printed_at"
    t.bigint "printed_by_id"
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.index ["delivery_order_no"], name: "index_delivery_orders_on_delivery_order_no", unique: true
    t.index ["outbound_order_id"], name: "index_delivery_orders_on_outbound_order_id"
    t.index ["printed_by_id"], name: "index_delivery_orders_on_printed_by_id"
  end

  create_table "destinations", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.text "address"
    t.string "city"
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "destination_type", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_destinations_on_code", unique: true
  end

  create_table "dms_orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "external_order_no", null: false
    t.jsonb "payload_json"
    t.datetime "received_at", null: false
    t.string "sales_order_no"
    t.string "status", default: "received", null: false
    t.datetime "updated_at", null: false
    t.index ["external_order_no"], name: "index_dms_orders_on_external_order_no", unique: true
  end

  create_table "fssc_status_jobs", force: :cascade do |t|
    t.bigint "carrier_invoice_header_id", null: false
    t.datetime "created_at", null: false
    t.datetime "processed_at"
    t.jsonb "request_payload"
    t.jsonb "response_payload"
    t.string "status", default: "queued", null: false
    t.datetime "updated_at", null: false
    t.index ["carrier_invoice_header_id"], name: "index_fssc_status_jobs_on_carrier_invoice_header_id"
  end

  create_table "fssc_status_syncs", force: :cascade do |t|
    t.bigint "carrier_invoice_header_id", null: false
    t.datetime "created_at", null: false
    t.jsonb "request_payload"
    t.jsonb "response_payload"
    t.string "sync_status", default: "queued", null: false
    t.datetime "synced_at"
    t.datetime "updated_at", null: false
    t.index ["carrier_invoice_header_id"], name: "index_fssc_status_syncs_on_carrier_invoice_header_id"
  end

  create_table "gate_outs", force: :cascade do |t|
    t.bigint "actual_outbound_id"
    t.bigint "confirmed_by"
    t.datetime "created_at", null: false
    t.string "gate_no"
    t.datetime "gate_out_date"
    t.string "gate_out_no", null: false
    t.datetime "gate_out_time", null: false
    t.bigint "outbound_order_id"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.bigint "verified_by_id"
    t.index ["actual_outbound_id"], name: "index_gate_outs_on_actual_outbound_id"
    t.index ["gate_out_no"], name: "index_gate_outs_on_gate_out_no", unique: true
    t.index ["outbound_order_id"], name: "index_gate_outs_on_outbound_order_id"
    t.index ["vehicle_id", "gate_out_time"], name: "index_gate_outs_on_vehicle_id_and_gate_out_time"
    t.index ["vehicle_id"], name: "index_gate_outs_on_vehicle_id"
    t.index ["verified_by_id"], name: "index_gate_outs_on_verified_by_id"
  end

  create_table "hold_reasons", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_hold_reasons_on_code", unique: true
  end

  create_table "hyvision_import_jobs", force: :cascade do |t|
    t.string "batch_no", null: false
    t.datetime "created_at", null: false
    t.integer "failed_rows", default: 0, null: false
    t.datetime "processed_at"
    t.datetime "requested_at", null: false
    t.string "status", default: "queued", null: false
    t.integer "success_rows", default: 0, null: false
    t.integer "total_rows", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["batch_no"], name: "index_hyvision_import_jobs_on_batch_no", unique: true
  end

  create_table "inspection_template_items", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.bigint "inspection_template_id", null: false
    t.string "item_name", null: false
    t.integer "item_no"
    t.string "item_type", null: false
    t.integer "line_no", null: false
    t.boolean "mandatory_flag", default: false, null: false
    t.boolean "required_flag", default: false, null: false
    t.datetime "updated_at", null: false
    t.index ["inspection_template_id", "line_no"], name: "index_inspection_template_items_on_template_and_line", unique: true
    t.index ["inspection_template_id"], name: "index_inspection_template_items_on_inspection_template_id"
  end

  create_table "inspection_templates", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "inspection_type", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_inspection_templates_on_code", unique: true
  end

  create_table "integration_endpoints", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "endpoint_type", null: false
    t.string "method", default: "POST", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.string "url", null: false
    t.index ["code"], name: "index_integration_endpoints_on_code", unique: true
  end

  create_table "integration_jobs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "endpoint_id"
    t.bigint "integration_endpoint_id", null: false
    t.string "integration_type", null: false
    t.datetime "next_retry_at"
    t.string "payload_ref"
    t.jsonb "request_payload"
    t.jsonb "response_payload"
    t.integer "retry_count", default: 0, null: false
    t.string "source_module", null: false
    t.string "status", default: "queued", null: false
    t.datetime "updated_at", null: false
    t.index ["integration_endpoint_id"], name: "index_integration_jobs_on_integration_endpoint_id"
    t.index ["status", "next_retry_at"], name: "index_integration_jobs_on_status_and_next_retry_at"
  end

  create_table "integration_logs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "integration_job_id", null: false
    t.text "log_message"
    t.string "log_type", null: false
    t.datetime "logged_at", null: false
    t.datetime "updated_at", null: false
    t.index ["integration_job_id"], name: "index_integration_logs_on_integration_job_id"
  end

  create_table "inventories", force: :cascade do |t|
    t.string "case_mark_no"
    t.datetime "created_at", null: false
    t.date "expiry_date"
    t.bigint "inventory_status_id", null: false
    t.bigint "location_id", null: false
    t.string "lot_no"
    t.bigint "part_id", null: false
    t.decimal "qty_available", precision: 18, scale: 4, default: "0.0", null: false
    t.decimal "qty_blocked", precision: 18, scale: 4, default: "0.0", null: false
    t.decimal "qty_damaged", precision: 18, scale: 4, default: "0.0", null: false
    t.decimal "qty_on_hand", precision: 18, scale: 4, default: "0.0", null: false
    t.decimal "qty_reserved", precision: 18, scale: 4, default: "0.0", null: false
    t.datetime "received_at"
    t.string "serial_no"
    t.datetime "updated_at", null: false
    t.bigint "warehouse_area_id"
    t.bigint "warehouse_id", null: false
    t.bigint "warehouse_zone_id"
    t.index ["case_mark_no"], name: "index_inventories_on_case_mark_no"
    t.index ["inventory_status_id"], name: "index_inventories_on_inventory_status_id"
    t.index ["location_id"], name: "index_inventories_on_location_id"
    t.index ["lot_no"], name: "index_inventories_on_lot_no"
    t.index ["part_id", "location_id", "inventory_status_id"], name: "index_inventories_on_part_location_status"
    t.index ["part_id"], name: "index_inventories_on_part_id"
    t.index ["warehouse_area_id"], name: "index_inventories_on_warehouse_area_id"
    t.index ["warehouse_id"], name: "index_inventories_on_warehouse_id"
    t.index ["warehouse_zone_id"], name: "index_inventories_on_warehouse_zone_id"
  end

  create_table "inventory_lots", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "expiry_date"
    t.bigint "inventory_id", null: false
    t.string "lot_no", null: false
    t.date "manufacture_date"
    t.decimal "qty", precision: 18, scale: 4, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.index ["inventory_id"], name: "index_inventory_lots_on_inventory_id"
    t.index ["lot_no"], name: "index_inventory_lots_on_lot_no"
  end

  create_table "inventory_movements", force: :cascade do |t|
    t.decimal "balance_after", precision: 18, scale: 4
    t.string "case_mark_no"
    t.datetime "created_at", null: false
    t.bigint "destination_location_id"
    t.bigint "destination_warehouse_id"
    t.bigint "inventory_id"
    t.string "lot_no"
    t.datetime "movement_at", null: false
    t.string "movement_no", null: false
    t.string "movement_type", null: false
    t.bigint "part_id", null: false
    t.bigint "performed_by_id"
    t.decimal "qty", precision: 18, scale: 4, default: "0.0", null: false
    t.bigint "reference_id", null: false
    t.string "reference_type", null: false
    t.text "remarks"
    t.bigint "source_location_id"
    t.bigint "source_warehouse_id"
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36, null: false
    t.index ["destination_location_id"], name: "index_inventory_movements_on_destination_location_id"
    t.index ["destination_warehouse_id"], name: "index_inventory_movements_on_destination_warehouse_id"
    t.index ["inventory_id"], name: "index_inventory_movements_on_inventory_id"
    t.index ["movement_no"], name: "index_inventory_movements_on_movement_no", unique: true
    t.index ["part_id", "movement_at"], name: "index_inventory_movements_on_part_id_and_movement_at"
    t.index ["part_id"], name: "index_inventory_movements_on_part_id"
    t.index ["performed_by_id"], name: "index_inventory_movements_on_performed_by_id"
    t.index ["source_location_id"], name: "index_inventory_movements_on_source_location_id"
    t.index ["source_warehouse_id"], name: "index_inventory_movements_on_source_warehouse_id"
    t.index ["uuid"], name: "index_inventory_movements_on_uuid", unique: true
  end

  create_table "inventory_statuses", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.boolean "available_flag", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.boolean "usable_flag"
    t.index ["code"], name: "index_inventory_statuses_on_code", unique: true
  end

  create_table "invoice_approval_logs", force: :cascade do |t|
    t.string "action"
    t.datetime "action_at"
    t.bigint "action_by"
    t.bigint "carrier_invoice_header_id", null: false
    t.datetime "changed_at", null: false
    t.bigint "changed_by_id"
    t.datetime "created_at", null: false
    t.string "new_status", null: false
    t.text "notes"
    t.string "old_status"
    t.text "remarks"
    t.datetime "updated_at", null: false
    t.index ["carrier_invoice_header_id"], name: "index_invoice_approval_logs_on_carrier_invoice_header_id"
    t.index ["changed_by_id"], name: "index_invoice_approval_logs_on_changed_by_id"
  end

  create_table "issue_headers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "issue_date", null: false
    t.string "issue_no", null: false
    t.string "issue_type", null: false
    t.bigint "issued_by_id"
    t.bigint "production_line_id", null: false
    t.string "reference_no"
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.index ["issue_no"], name: "index_issue_headers_on_issue_no", unique: true
    t.index ["issued_by_id"], name: "index_issue_headers_on_issued_by_id"
    t.index ["production_line_id"], name: "index_issue_headers_on_production_line_id"
  end

  create_table "issue_items", force: :cascade do |t|
    t.string "case_mark_no"
    t.datetime "created_at", null: false
    t.bigint "destination_line_id", null: false
    t.bigint "issue_header_id", null: false
    t.bigint "issue_id"
    t.string "lot_no"
    t.bigint "part_id", null: false
    t.decimal "qty", precision: 18, scale: 4, default: "0.0", null: false
    t.text "remarks"
    t.bigint "source_location_id", null: false
    t.datetime "updated_at", null: false
    t.index ["destination_line_id"], name: "index_issue_items_on_destination_line_id"
    t.index ["issue_header_id"], name: "index_issue_items_on_issue_header_id"
    t.index ["part_id"], name: "index_issue_items_on_part_id"
    t.index ["source_location_id"], name: "index_issue_items_on_source_location_id"
  end

  create_table "kd_shipments", force: :cascade do |t|
    t.date "arrival_date"
    t.datetime "created_at", null: false
    t.bigint "created_by_id"
    t.date "eta_date"
    t.date "etd_date"
    t.date "shipment_date"
    t.string "shipment_no", null: false
    t.string "shipment_type", default: "import"
    t.string "source_ref_no"
    t.string "source_system"
    t.string "status", default: "draft", null: false
    t.bigint "supplier_id"
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36, null: false
    t.string "vessel_name"
    t.index ["created_by_id"], name: "index_kd_shipments_on_created_by_id"
    t.index ["shipment_no"], name: "index_kd_shipments_on_shipment_no", unique: true
    t.index ["supplier_id"], name: "index_kd_shipments_on_supplier_id"
    t.index ["uuid"], name: "index_kd_shipments_on_uuid", unique: true
  end

  create_table "kitting_order_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "kitting_order_id", null: false
    t.bigint "part_id", null: false
    t.decimal "picked_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.decimal "required_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.decimal "shortage_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.string "status", default: "open", null: false
    t.datetime "updated_at", null: false
    t.index ["kitting_order_id"], name: "index_kitting_order_items_on_kitting_order_id"
    t.index ["part_id"], name: "index_kitting_order_items_on_part_id"
  end

  create_table "kitting_orders", force: :cascade do |t|
    t.bigint "approved_by_id"
    t.datetime "created_at", null: false
    t.string "kitting_no", null: false
    t.string "kitting_type", null: false
    t.bigint "production_line_id", null: false
    t.string "request_no"
    t.bigint "requested_by_id"
    t.date "schedule_date", null: false
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.index ["approved_by_id"], name: "index_kitting_orders_on_approved_by_id"
    t.index ["kitting_no"], name: "index_kitting_orders_on_kitting_no", unique: true
    t.index ["production_line_id"], name: "index_kitting_orders_on_production_line_id"
    t.index ["requested_by_id"], name: "index_kitting_orders_on_requested_by_id"
  end

  create_table "menus", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.string "icon"
    t.string "name", null: false
    t.bigint "parent_id"
    t.string "path"
    t.integer "position", default: 0
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["deleted_at"], name: "index_menus_on_deleted_at"
    t.index ["parent_id"], name: "index_menus_on_parent_id"
    t.index ["status"], name: "index_menus_on_status"
  end

  create_table "notifications", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.text "message", null: false
    t.string "notification_type", default: "info", null: false
    t.datetime "read_at"
    t.bigint "reference_id"
    t.string "reference_type"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["reference_type", "reference_id"], name: "index_notifications_on_reference_type_and_reference_id"
    t.index ["user_id"], name: "index_notifications_on_user_id"
  end

  create_table "number_sequences", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.integer "current_value", default: 0, null: false
    t.string "module_code", null: false
    t.string "period_type", default: "yearly", null: false
    t.string "plant_code"
    t.string "prefix", null: false
    t.string "reset_rule", default: "yearly", null: false
    t.datetime "updated_at", null: false
    t.index ["module_code", "prefix", "plant_code"], name: "index_number_sequences_on_module_prefix_plant", unique: true
  end

  create_table "oem_invoice_status_logs", force: :cascade do |t|
    t.bigint "carrier_invoice_header_id", null: false
    t.datetime "changed_at", null: false
    t.bigint "changed_by_id"
    t.datetime "created_at", null: false
    t.string "fssc_no"
    t.string "new_status"
    t.string "old_status"
    t.string "status", null: false
    t.string "status_code"
    t.datetime "updated_at", null: false
    t.index ["carrier_invoice_header_id"], name: "index_oem_invoice_status_logs_on_carrier_invoice_header_id"
    t.index ["changed_by_id"], name: "index_oem_invoice_status_logs_on_changed_by_id"
  end

  create_table "outbound_order_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "load_status", default: "pending", null: false
    t.bigint "outbound_order_id", null: false
    t.string "outbound_status", default: "pending", null: false
    t.string "pick_status", default: "pending", null: false
    t.integer "sequence_no"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.string "vin", null: false
    t.index ["outbound_order_id"], name: "index_outbound_order_items_on_outbound_order_id"
    t.index ["vehicle_id"], name: "index_outbound_order_items_on_vehicle_id"
  end

  create_table "outbound_orders", force: :cascade do |t|
    t.bigint "carrier_id"
    t.datetime "created_at", null: false
    t.bigint "created_by_id"
    t.bigint "dealer_id"
    t.string "delivery_order_no"
    t.bigint "destination_id"
    t.date "outbound_date"
    t.string "outbound_no", null: false
    t.bigint "outbound_request_id"
    t.string "outbound_type", null: false
    t.string "request_source", null: false
    t.string "sales_order_no"
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.index ["carrier_id"], name: "index_outbound_orders_on_carrier_id"
    t.index ["created_by_id"], name: "index_outbound_orders_on_created_by_id"
    t.index ["dealer_id"], name: "index_outbound_orders_on_dealer_id"
    t.index ["destination_id"], name: "index_outbound_orders_on_destination_id"
    t.index ["outbound_no"], name: "index_outbound_orders_on_outbound_no", unique: true
    t.index ["outbound_request_id"], name: "index_outbound_orders_on_outbound_request_id"
  end

  create_table "outbound_requests", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "dealer_id"
    t.string "outbound_type", null: false
    t.jsonb "raw_payload_json"
    t.datetime "request_date", null: false
    t.string "request_no", null: false
    t.string "request_source"
    t.string "sales_order_no"
    t.string "source_system", null: false
    t.string "status", default: "new", null: false
    t.datetime "updated_at", null: false
    t.index ["dealer_id"], name: "index_outbound_requests_on_dealer_id"
    t.index ["request_no"], name: "index_outbound_requests_on_request_no", unique: true
  end

  create_table "packaging_types", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.decimal "qty_per_box", precision: 18, scale: 4
    t.decimal "qty_per_pallet", precision: 18, scale: 4
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_packaging_types_on_code", unique: true
  end

  create_table "packing_list_headers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "import_file_name"
    t.string "import_status", default: "draft", null: false
    t.bigint "kd_shipment_id"
    t.date "packing_date"
    t.string "packing_list_no", null: false
    t.bigint "shipment_id"
    t.string "source_system"
    t.datetime "updated_at", null: false
    t.bigint "uploaded_by_id"
    t.index ["kd_shipment_id"], name: "index_packing_list_headers_on_kd_shipment_id"
    t.index ["packing_list_no"], name: "index_packing_list_headers_on_packing_list_no", unique: true
    t.index ["uploaded_by_id"], name: "index_packing_list_headers_on_uploaded_by_id"
  end

  create_table "packing_list_items", force: :cascade do |t|
    t.string "case_mark_no", null: false
    t.datetime "created_at", null: false
    t.string "expected_location_code"
    t.decimal "expected_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.bigint "expected_warehouse_id"
    t.integer "line_no", default: 1, null: false
    t.string "packaging_level"
    t.bigint "packing_list_header_id", null: false
    t.string "parent_case_mark_no"
    t.bigint "part_id"
    t.string "part_name"
    t.string "part_no", null: false
    t.decimal "qty", precision: 18, scale: 4
    t.text "remarks"
    t.string "uom"
    t.string "uom_code"
    t.datetime "updated_at", null: false
    t.index ["case_mark_no"], name: "index_packing_list_items_on_case_mark_no"
    t.index ["expected_warehouse_id"], name: "index_packing_list_items_on_expected_warehouse_id"
    t.index ["packing_list_header_id", "line_no"], name: "index_packing_list_items_on_header_and_line", unique: true
    t.index ["packing_list_header_id"], name: "index_packing_list_items_on_packing_list_header_id"
    t.index ["part_id"], name: "index_packing_list_items_on_part_id"
  end

  create_table "part_categories", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_part_categories_on_code", unique: true
  end

  create_table "part_supplier_maps", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.boolean "is_primary", default: false, null: false
    t.bigint "part_id", null: false
    t.bigint "supplier_id", null: false
    t.string "supplier_part_no"
    t.datetime "updated_at", null: false
    t.index ["part_id", "supplier_id"], name: "index_part_supplier_maps_on_part_id_and_supplier_id", unique: true
    t.index ["part_id"], name: "index_part_supplier_maps_on_part_id"
    t.index ["supplier_id"], name: "index_part_supplier_maps_on_supplier_id"
  end

  create_table "part_trace_logs", force: :cascade do |t|
    t.string "case_mark_no"
    t.datetime "created_at", null: false
    t.datetime "event_at", null: false
    t.string "lot_no"
    t.bigint "part_id", null: false
    t.text "remarks"
    t.string "source_module", null: false
    t.bigint "source_ref_id"
    t.string "trace_no", null: false
    t.datetime "updated_at", null: false
    t.index ["part_id"], name: "index_part_trace_logs_on_part_id"
    t.index ["trace_no"], name: "index_part_trace_logs_on_trace_no", unique: true
  end

  create_table "parts", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "barcode"
    t.bigint "category_id"
    t.datetime "created_at", null: false
    t.bigint "created_by"
    t.boolean "lot_required", default: false, null: false
    t.decimal "max_stock", precision: 18, scale: 4
    t.decimal "min_stock", precision: 18, scale: 4
    t.bigint "packaging_type_id"
    t.string "part_alias"
    t.bigint "part_category_id", null: false
    t.string "part_name", null: false
    t.string "part_no", null: false
    t.string "qr_code"
    t.decimal "safety_stock", precision: 18, scale: 4
    t.boolean "serial_required", default: false, null: false
    t.integer "shelf_life_days"
    t.bigint "uom_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "updated_by"
    t.string "uuid", limit: 36, null: false
    t.index ["packaging_type_id"], name: "index_parts_on_packaging_type_id"
    t.index ["part_category_id"], name: "index_parts_on_part_category_id"
    t.index ["part_no"], name: "index_parts_on_part_no", unique: true
    t.index ["uom_id"], name: "index_parts_on_uom_id"
    t.index ["uuid"], name: "index_parts_on_uuid", unique: true
  end

  create_table "permissions", force: :cascade do |t|
    t.string "action_code", null: false
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.string "module_code", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["module_code", "action_code"], name: "index_permissions_on_module_code_and_action_code", unique: true
  end

  create_table "picking_list_items", force: :cascade do |t|
    t.string "case_mark_no"
    t.datetime "created_at", null: false
    t.string "lot_no"
    t.bigint "part_id", null: false
    t.decimal "picked_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.bigint "picking_list_id", null: false
    t.decimal "required_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.bigint "source_location_id", null: false
    t.decimal "suggested_qty", precision: 18, scale: 4
    t.datetime "updated_at", null: false
    t.index ["part_id"], name: "index_picking_list_items_on_part_id"
    t.index ["picking_list_id"], name: "index_picking_list_items_on_picking_list_id"
    t.index ["source_location_id"], name: "index_picking_list_items_on_source_location_id"
  end

  create_table "picking_lists", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "created_by_id"
    t.bigint "kitting_order_id"
    t.datetime "picking_date"
    t.string "picking_no", null: false
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.bigint "warehouse_id", null: false
    t.index ["created_by_id"], name: "index_picking_lists_on_created_by_id"
    t.index ["kitting_order_id"], name: "index_picking_lists_on_kitting_order_id"
    t.index ["picking_no"], name: "index_picking_lists_on_picking_no", unique: true
    t.index ["warehouse_id"], name: "index_picking_lists_on_warehouse_id"
  end

  create_table "production_lines", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "area_name"
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_production_lines_on_code", unique: true
  end

  create_table "production_return_items", force: :cascade do |t|
    t.string "case_mark_no"
    t.datetime "created_at", null: false
    t.bigint "destination_location_id"
    t.string "lot_no"
    t.bigint "part_id", null: false
    t.bigint "production_return_id", null: false
    t.decimal "qty", precision: 18, scale: 4, default: "0.0", null: false
    t.string "return_condition", null: false
    t.bigint "target_location_id"
    t.datetime "updated_at", null: false
    t.index ["destination_location_id"], name: "index_production_return_items_on_destination_location_id"
    t.index ["part_id"], name: "index_production_return_items_on_part_id"
    t.index ["production_return_id"], name: "index_production_return_items_on_production_return_id"
  end

  create_table "production_returns", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "production_line_id", null: false
    t.datetime "return_date", null: false
    t.string "return_no", null: false
    t.bigint "returned_by_id"
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.index ["production_line_id"], name: "index_production_returns_on_production_line_id"
    t.index ["return_no"], name: "index_production_returns_on_return_no", unique: true
    t.index ["returned_by_id"], name: "index_production_returns_on_returned_by_id"
  end

  create_table "putaway_items", force: :cascade do |t|
    t.string "case_mark_no", null: false
    t.datetime "created_at", null: false
    t.bigint "destination_location_id", null: false
    t.bigint "location_id"
    t.bigint "part_id", null: false
    t.bigint "putaway_id", null: false
    t.decimal "putaway_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.decimal "qty", precision: 18, scale: 4
    t.bigint "receipt_item_id", null: false
    t.text "remarks"
    t.datetime "updated_at", null: false
    t.index ["destination_location_id"], name: "index_putaway_items_on_destination_location_id"
    t.index ["part_id"], name: "index_putaway_items_on_part_id"
    t.index ["putaway_id"], name: "index_putaway_items_on_putaway_id"
    t.index ["receipt_item_id"], name: "index_putaway_items_on_receipt_item_id"
  end

  create_table "putaways", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "performed_by_id"
    t.datetime "putaway_date", null: false
    t.string "putaway_no", null: false
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36, null: false
    t.bigint "warehouse_id", null: false
    t.index ["performed_by_id"], name: "index_putaways_on_performed_by_id"
    t.index ["putaway_no"], name: "index_putaways_on_putaway_no", unique: true
    t.index ["uuid"], name: "index_putaways_on_uuid", unique: true
    t.index ["warehouse_id"], name: "index_putaways_on_warehouse_id"
  end

  create_table "qc_inspection_items", force: :cascade do |t|
    t.decimal "accepted_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.text "notes"
    t.bigint "qc_inspection_id", null: false
    t.bigint "qc_status_id", null: false
    t.bigint "receipt_item_id", null: false
    t.decimal "rejected_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.index ["qc_inspection_id"], name: "index_qc_inspection_items_on_qc_inspection_id"
    t.index ["qc_status_id"], name: "index_qc_inspection_items_on_qc_status_id"
    t.index ["receipt_item_id"], name: "index_qc_inspection_items_on_receipt_item_id"
  end

  create_table "qc_inspections", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "inspection_date", null: false
    t.bigint "inspector_id", null: false
    t.string "qc_no", null: false
    t.bigint "receipt_id", null: false
    t.text "remarks"
    t.string "result", default: "pending", null: false
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36, null: false
    t.index ["inspector_id"], name: "index_qc_inspections_on_inspector_id"
    t.index ["qc_no"], name: "index_qc_inspections_on_qc_no", unique: true
    t.index ["receipt_id"], name: "index_qc_inspections_on_receipt_id"
    t.index ["uuid"], name: "index_qc_inspections_on_uuid", unique: true
  end

  create_table "qc_statuses", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_qc_statuses_on_code", unique: true
  end

  create_table "reason_codes", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "module"
    t.string "module_code", null: false
    t.string "name", null: false
    t.string "reason_type", null: false
    t.datetime "updated_at", null: false
    t.index ["module_code", "code"], name: "index_reason_codes_on_module_code_and_code", unique: true
  end

  create_table "receipt_items", force: :cascade do |t|
    t.string "case_mark_no", null: false
    t.datetime "created_at", null: false
    t.decimal "damaged_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.decimal "expected_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.bigint "inventory_status_id"
    t.integer "line_no", default: 1, null: false
    t.bigint "packing_list_item_id"
    t.bigint "part_id", null: false
    t.bigint "qc_status_id"
    t.bigint "receipt_id", null: false
    t.decimal "received_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.text "remarks"
    t.decimal "shortage_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.boolean "unpack_required", default: false, null: false
    t.datetime "updated_at", null: false
    t.index ["case_mark_no"], name: "index_receipt_items_on_case_mark_no"
    t.index ["inventory_status_id"], name: "index_receipt_items_on_inventory_status_id"
    t.index ["packing_list_item_id"], name: "index_receipt_items_on_packing_list_item_id"
    t.index ["part_id"], name: "index_receipt_items_on_part_id"
    t.index ["qc_status_id"], name: "index_receipt_items_on_qc_status_id"
    t.index ["receipt_id"], name: "index_receipt_items_on_receipt_id"
  end

  create_table "receipts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "receipt_date", null: false
    t.string "receipt_no", null: false
    t.string "receipt_type", null: false
    t.bigint "received_by_id"
    t.text "remarks"
    t.string "source_ref_no"
    t.string "source_type", null: false
    t.string "status", default: "draft", null: false
    t.datetime "submitted_at"
    t.bigint "submitted_by_id"
    t.bigint "supplier_id"
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36, null: false
    t.bigint "warehouse_id", null: false
    t.index ["receipt_no"], name: "index_receipts_on_receipt_no", unique: true
    t.index ["received_by_id"], name: "index_receipts_on_received_by_id"
    t.index ["submitted_by_id"], name: "index_receipts_on_submitted_by_id"
    t.index ["supplier_id"], name: "index_receipts_on_supplier_id"
    t.index ["uuid"], name: "index_receipts_on_uuid", unique: true
    t.index ["warehouse_id"], name: "index_receipts_on_warehouse_id"
  end

  create_table "repair_actions", force: :cascade do |t|
    t.datetime "action_date", null: false
    t.text "action_note"
    t.text "action_notes"
    t.datetime "created_at", null: false
    t.bigint "performed_by_id"
    t.bigint "repair_request_id", null: false
    t.bigint "repaired_by"
    t.string "status", default: "in_progress", null: false
    t.datetime "updated_at", null: false
    t.index ["performed_by_id"], name: "index_repair_actions_on_performed_by_id"
    t.index ["repair_request_id"], name: "index_repair_actions_on_repair_request_id"
  end

  create_table "repair_requests", force: :cascade do |t|
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.string "repair_no", null: false
    t.string "repair_status", default: "open", null: false
    t.datetime "request_date", null: false
    t.bigint "requested_by"
    t.bigint "requested_by_id"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_damage_id", null: false
    t.bigint "vehicle_id", null: false
    t.index ["repair_no"], name: "index_repair_requests_on_repair_no", unique: true
    t.index ["requested_by_id"], name: "index_repair_requests_on_requested_by_id"
    t.index ["vehicle_damage_id"], name: "index_repair_requests_on_vehicle_damage_id"
    t.index ["vehicle_id"], name: "index_repair_requests_on_vehicle_id"
  end

  create_table "retry_queues", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "next_retry_at"
    t.integer "retry_count", default: 0, null: false
    t.string "retry_type", null: false
    t.string "source_module", null: false
    t.bigint "source_ref_id"
    t.string "status", default: "pending", null: false
    t.datetime "updated_at", null: false
  end

  create_table "rfid_handheld_events", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "device_code", null: false
    t.string "epc_code", null: false
    t.bigint "operator_id"
    t.jsonb "raw_payload"
    t.datetime "scanned_at", null: false
    t.datetime "updated_at", null: false
    t.index ["epc_code", "scanned_at"], name: "index_rfid_handheld_events_on_epc_code_and_scanned_at"
    t.index ["operator_id"], name: "index_rfid_handheld_events_on_operator_id"
  end

  create_table "rfid_reader_events", force: :cascade do |t|
    t.string "area_code"
    t.datetime "created_at", null: false
    t.string "epc_code", null: false
    t.jsonb "raw_payload"
    t.datetime "read_at", null: false
    t.string "reader_code", null: false
    t.datetime "updated_at", null: false
    t.string "zone_code"
    t.index ["epc_code", "read_at"], name: "index_rfid_reader_events_on_epc_code_and_read_at"
  end

  create_table "rfid_tag_lifecycle_logs", force: :cascade do |t|
    t.datetime "action_at", null: false
    t.bigint "action_by_id"
    t.string "action_type", null: false
    t.datetime "created_at", null: false
    t.text "note"
    t.bigint "rfid_tag_id", null: false
    t.datetime "updated_at", null: false
    t.index ["action_by_id"], name: "index_rfid_tag_lifecycle_logs_on_action_by_id"
    t.index ["rfid_tag_id"], name: "index_rfid_tag_lifecycle_logs_on_rfid_tag_id"
  end

  create_table "rfid_tags", force: :cascade do |t|
    t.datetime "activated_at"
    t.datetime "bound_at"
    t.datetime "created_at", null: false
    t.datetime "deactivated_at"
    t.string "epc_code", limit: 80, null: false
    t.string "status", limit: 20, default: "available", null: false
    t.string "tag_code"
    t.string "tag_type"
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["tenant_id", "epc_code"], name: "index_rfid_tags_on_tenant_id_and_epc_code", unique: true
    t.index ["tenant_id"], name: "index_rfid_tags_on_tenant_id"
  end

  create_table "role_accesses", force: :cascade do |t|
    t.boolean "can_approve", default: false, null: false
    t.boolean "can_create", default: false, null: false
    t.boolean "can_destroy", default: false, null: false
    t.boolean "can_export", default: false, null: false
    t.boolean "can_index", default: false, null: false
    t.boolean "can_show", default: false, null: false
    t.boolean "can_update", default: false, null: false
    t.datetime "created_at", null: false
    t.string "resource", null: false
    t.bigint "role_id", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id", "resource"], name: "index_role_accesses_on_role_id_and_resource", unique: true
    t.index ["role_id"], name: "index_role_accesses_on_role_id"
  end

  create_table "role_menu_accesses", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "menu_id", null: false
    t.bigint "role_id", null: false
    t.datetime "updated_at", null: false
    t.boolean "visible", default: false, null: false
    t.index ["menu_id"], name: "index_role_menu_accesses_on_menu_id"
    t.index ["role_id", "menu_id"], name: "index_role_menu_accesses_on_role_id_and_menu_id", unique: true
    t.index ["role_id"], name: "index_role_menu_accesses_on_role_id"
  end

  create_table "role_permissions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "permission_id", null: false
    t.bigint "role_id", null: false
    t.datetime "updated_at", null: false
    t.index ["permission_id"], name: "index_role_permissions_on_permission_id"
    t.index ["role_id", "permission_id"], name: "index_role_permissions_on_role_id_and_permission_id", unique: true
    t.index ["role_id"], name: "index_role_permissions_on_role_id"
  end

  create_table "roles", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.text "description"
    t.boolean "is_system", default: false, null: false
    t.string "name", null: false
    t.integer "priority", default: 0, null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_roles_on_code", unique: true
    t.index ["code"], name: "index_roles_on_code_v2", unique: true
    t.index ["deleted_at"], name: "index_roles_on_deleted_at"
    t.index ["name"], name: "index_roles_on_name", unique: true
    t.index ["status"], name: "index_roles_on_status"
  end

  create_table "sap_sync_jobs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "reference_id", null: false
    t.string "reference_type", null: false
    t.jsonb "request_payload"
    t.jsonb "response_payload"
    t.string "status", default: "queued", null: false
    t.datetime "synced_at"
    t.datetime "updated_at", null: false
    t.index ["reference_type", "reference_id"], name: "index_sap_sync_jobs_on_reference_type_and_reference_id"
  end

  create_table "shortages", force: :cascade do |t|
    t.decimal "actual_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.decimal "available_qty", precision: 18, scale: 4
    t.datetime "created_at", null: false
    t.decimal "expected_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.bigint "part_id", null: false
    t.decimal "required_qty", precision: 18, scale: 4
    t.string "shortage_no", null: false
    t.decimal "shortage_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.bigint "source_id", null: false
    t.string "source_module"
    t.bigint "source_ref_id"
    t.string "source_type", null: false
    t.string "status", default: "open", null: false
    t.datetime "updated_at", null: false
    t.index ["part_id"], name: "index_shortages_on_part_id"
    t.index ["shortage_no"], name: "index_shortages_on_shortage_no", unique: true
  end

  create_table "stock_adjustment_items", force: :cascade do |t|
    t.decimal "actual_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.bigint "inventory_id", null: false
    t.text "notes"
    t.text "remarks"
    t.bigint "stock_adjustment_id", null: false
    t.decimal "system_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.decimal "variance_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.index ["inventory_id"], name: "index_stock_adjustment_items_on_inventory_id"
    t.index ["stock_adjustment_id"], name: "index_stock_adjustment_items_on_stock_adjustment_id"
  end

  create_table "stock_adjustments", force: :cascade do |t|
    t.datetime "adjustment_date", null: false
    t.string "adjustment_no", null: false
    t.datetime "approved_at"
    t.bigint "approved_by_id"
    t.datetime "created_at", null: false
    t.bigint "reason_code_id", null: false
    t.text "remarks"
    t.bigint "requested_by_id", null: false
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.bigint "warehouse_id", null: false
    t.index ["adjustment_no"], name: "index_stock_adjustments_on_adjustment_no", unique: true
    t.index ["approved_by_id"], name: "index_stock_adjustments_on_approved_by_id"
    t.index ["reason_code_id"], name: "index_stock_adjustments_on_reason_code_id"
    t.index ["requested_by_id"], name: "index_stock_adjustments_on_requested_by_id"
    t.index ["warehouse_id"], name: "index_stock_adjustments_on_warehouse_id"
  end

  create_table "stock_opname_items", force: :cascade do |t|
    t.decimal "count_qty_1", precision: 18, scale: 4
    t.decimal "count_qty_2", precision: 18, scale: 4
    t.decimal "counted_qty", precision: 18, scale: 4
    t.datetime "created_at", null: false
    t.decimal "final_qty", precision: 18, scale: 4
    t.bigint "inventory_id", null: false
    t.integer "recount_count", default: 0, null: false
    t.string "status", default: "pending", null: false
    t.bigint "stock_opname_id", null: false
    t.decimal "system_qty", precision: 18, scale: 4, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.decimal "variance_qty", precision: 18, scale: 4
    t.index ["inventory_id"], name: "index_stock_opname_items_on_inventory_id"
    t.index ["stock_opname_id"], name: "index_stock_opname_items_on_stock_opname_id"
  end

  create_table "stock_opnames", force: :cascade do |t|
    t.bigint "approved_by_id"
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.date "end_date"
    t.string "freeze_scope", null: false
    t.string "opname_no", null: false
    t.date "start_date", null: false
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.decimal "variance_total", precision: 18, scale: 4
    t.bigint "warehouse_id", null: false
    t.index ["approved_by_id"], name: "index_stock_opnames_on_approved_by_id"
    t.index ["created_by_id"], name: "index_stock_opnames_on_created_by_id"
    t.index ["opname_no"], name: "index_stock_opnames_on_opname_no", unique: true
    t.index ["warehouse_id"], name: "index_stock_opnames_on_warehouse_id"
  end

  create_table "storage_locations", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "barcode_value", limit: 80
    t.string "bin_type"
    t.decimal "capacity_qty", precision: 18, scale: 2, default: "0.0", null: false
    t.decimal "capacity_volume", precision: 18, scale: 4
    t.string "code", limit: 50, null: false
    t.datetime "created_at", null: false
    t.string "level_no"
    t.string "location_type", limit: 30, default: "rack", null: false
    t.string "name", limit: 120, null: false
    t.string "rack_no"
    t.string "row_no"
    t.string "status", limit: 20, default: "active", null: false
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "warehouse_area_id"
    t.bigint "warehouse_id", null: false
    t.bigint "warehouse_zone_id"
    t.index ["tenant_id"], name: "index_storage_locations_on_tenant_id"
    t.index ["warehouse_id", "code"], name: "index_storage_locations_on_warehouse_id_and_code", unique: true
    t.index ["warehouse_id"], name: "index_storage_locations_on_warehouse_id"
  end

  create_table "supplier_delivery_photos", force: :cascade do |t|
    t.bigint "attachment_id"
    t.datetime "created_at", null: false
    t.string "photo_type", null: false
    t.bigint "supplier_delivery_update_id", null: false
    t.datetime "updated_at", null: false
    t.index ["supplier_delivery_update_id"], name: "index_supplier_delivery_photos_on_supplier_delivery_update_id"
  end

  create_table "supplier_delivery_updates", force: :cascade do |t|
    t.bigint "carrier_id", null: false
    t.datetime "created_at", null: false
    t.string "delivery_no"
    t.bigint "delivery_order_id"
    t.string "delivery_update_no", null: false
    t.boolean "final_submit_flag", default: false, null: false
    t.boolean "final_submitted_flag", default: false, null: false
    t.bigint "outbound_order_id"
    t.date "pickup_date"
    t.date "receiving_date"
    t.string "status", default: "on_delivery", null: false
    t.bigint "submitted_by"
    t.datetime "updated_at", null: false
    t.bigint "updated_by_id"
    t.index ["carrier_id"], name: "index_supplier_delivery_updates_on_carrier_id"
    t.index ["delivery_order_id"], name: "index_supplier_delivery_updates_on_delivery_order_id"
    t.index ["delivery_update_no"], name: "index_supplier_delivery_updates_on_delivery_no"
    t.index ["delivery_update_no"], name: "index_supplier_delivery_updates_on_delivery_update_no", unique: true
    t.index ["outbound_order_id"], name: "index_supplier_delivery_updates_on_outbound_order_id"
    t.index ["updated_by_id"], name: "index_supplier_delivery_updates_on_updated_by_id"
  end

  create_table "suppliers", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.text "address"
    t.string "code", null: false
    t.string "contact_person"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name", null: false
    t.string "phone"
    t.string "supplier_type", null: false
    t.string "tax_no"
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36, null: false
    t.index ["code"], name: "index_suppliers_on_code", unique: true
    t.index ["uuid"], name: "index_suppliers_on_uuid", unique: true
  end

  create_table "tenant_settings", force: :cascade do |t|
    t.text "company_address"
    t.string "company_email"
    t.string "company_logo"
    t.string "company_name"
    t.string "company_phone"
    t.string "company_tax_id"
    t.string "company_website"
    t.datetime "created_at", null: false
    t.jsonb "numbering_json"
    t.text "receipt_footer"
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.jsonb "whatsapp_templates_json"
    t.index ["tenant_id"], name: "index_tenant_settings_on_tenant_id"
  end

  create_table "tenants", force: :cascade do |t|
    t.string "code", limit: 40, null: false
    t.datetime "created_at", null: false
    t.string "name", limit: 120, null: false
    t.string "status", limit: 20, default: "active", null: false
    t.string "timezone", limit: 50, default: "Asia/Jakarta", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_tenants_on_code", unique: true
  end

  create_table "tms_shipments", force: :cascade do |t|
    t.string "carrier_name"
    t.datetime "created_at", null: false
    t.jsonb "payload_json"
    t.datetime "received_at", null: false
    t.string "shipment_no", null: false
    t.string "status", default: "received", null: false
    t.datetime "updated_at", null: false
    t.index ["shipment_no"], name: "index_tms_shipments_on_shipment_no", unique: true
  end

  create_table "towing_companies", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_towing_companies_on_code", unique: true
  end

  create_table "transfer_items", force: :cascade do |t|
    t.string "case_mark_no"
    t.datetime "created_at", null: false
    t.bigint "destination_location_id", null: false
    t.string "lot_no"
    t.bigint "part_id", null: false
    t.decimal "qty", precision: 18, scale: 4, default: "0.0", null: false
    t.text "remarks"
    t.bigint "source_location_id", null: false
    t.bigint "transfer_id", null: false
    t.datetime "updated_at", null: false
    t.index ["destination_location_id"], name: "index_transfer_items_on_destination_location_id"
    t.index ["part_id"], name: "index_transfer_items_on_part_id"
    t.index ["source_location_id"], name: "index_transfer_items_on_source_location_id"
    t.index ["transfer_id"], name: "index_transfer_items_on_transfer_id"
  end

  create_table "transfers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "created_by_id"
    t.bigint "destination_warehouse_id", null: false
    t.bigint "performed_by"
    t.bigint "reason_code_id"
    t.bigint "source_warehouse_id", null: false
    t.string "status", default: "draft", null: false
    t.datetime "transfer_date", null: false
    t.string "transfer_no", null: false
    t.string "transfer_type", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_transfers_on_created_by_id"
    t.index ["destination_warehouse_id"], name: "index_transfers_on_destination_warehouse_id"
    t.index ["reason_code_id"], name: "index_transfers_on_reason_code_id"
    t.index ["source_warehouse_id"], name: "index_transfers_on_source_warehouse_id"
    t.index ["transfer_no"], name: "index_transfers_on_transfer_no", unique: true
  end

  create_table "uoms", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_uoms_on_code", unique: true
  end

  create_table "user_roles", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "assigned_at"
    t.bigint "assigned_by_id"
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.bigint "plant_id"
    t.bigint "role_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.bigint "warehouse_id"
    t.bigint "yard_area_id"
    t.index ["assigned_by_id"], name: "index_user_roles_on_assigned_by_id"
    t.index ["role_id"], name: "index_user_roles_on_role_id"
    t.index ["user_id", "role_id"], name: "index_user_roles_on_user_id_and_role_id_unique", unique: true
    t.index ["user_id"], name: "index_user_roles_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.integer "account_status", default: 0, null: false
    t.boolean "active", default: true, null: false
    t.bigint "company_id"
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.string "current_sign_in_ip"
    t.datetime "deleted_at"
    t.string "email"
    t.string "employee_no"
    t.string "encrypted_password", default: "", null: false
    t.boolean "is_active"
    t.datetime "last_login"
    t.datetime "last_login_at"
    t.datetime "last_sign_in_at"
    t.string "last_sign_in_ip"
    t.integer "legacy_status", default: 1
    t.string "name"
    t.string "phone"
    t.bigint "plant_id"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "role", limit: 20, null: false
    t.integer "sign_in_count", default: 0, null: false
    t.string "status", limit: 20, null: false
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.string "user_type", limit: 30
    t.string "uuid", limit: 36
    t.index ["account_status"], name: "index_users_on_account_status"
    t.index ["deleted_at"], name: "index_users_on_deleted_at"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["legacy_status"], name: "index_users_on_legacy_status"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["tenant_id", "email"], name: "index_users_on_tenant_id_and_email", unique: true
    t.index ["tenant_id"], name: "index_users_on_tenant_id"
    t.index ["uuid"], name: "index_users_on_uuid", unique: true
  end

  create_table "vehicle_colors", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.string "color_hex"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "tenant_id"
    t.datetime "updated_at", null: false
    t.index ["tenant_id", "code"], name: "index_vehicle_colors_on_tenant_id_and_code", unique: true
  end

  create_table "vehicle_damages", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "damage_no", null: false
    t.bigint "damage_type_id", null: false
    t.string "location_on_vehicle", null: false
    t.integer "photo_count", default: 0, null: false
    t.text "remarks"
    t.datetime "reported_at", null: false
    t.bigint "reported_by_id"
    t.string "severity", null: false
    t.string "status", default: "open", null: false
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.index ["damage_no"], name: "index_vehicle_damages_on_damage_no", unique: true
    t.index ["damage_type_id"], name: "index_vehicle_damages_on_damage_type_id"
    t.index ["reported_by_id"], name: "index_vehicle_damages_on_reported_by_id"
    t.index ["vehicle_id"], name: "index_vehicle_damages_on_vehicle_id"
  end

  create_table "vehicle_handovers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "handover_date", null: false
    t.string "handover_no", null: false
    t.bigint "received_by"
    t.bigint "received_by_id"
    t.text "remarks"
    t.bigint "source_line_id"
    t.string "status", default: "created", null: false
    t.bigint "target_yard_area_id"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.index ["handover_no"], name: "index_vehicle_handovers_on_handover_no", unique: true
    t.index ["received_by_id"], name: "index_vehicle_handovers_on_received_by_id"
    t.index ["source_line_id"], name: "index_vehicle_handovers_on_source_line_id"
    t.index ["target_yard_area_id"], name: "index_vehicle_handovers_on_target_yard_area_id"
    t.index ["vehicle_id"], name: "index_vehicle_handovers_on_vehicle_id"
  end

  create_table "vehicle_hold_logs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "hold_at"
    t.bigint "hold_by_id"
    t.bigint "hold_reason_id", null: false
    t.string "hold_status", null: false
    t.datetime "released_at"
    t.bigint "released_by_id"
    t.text "remarks"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.index ["hold_by_id"], name: "index_vehicle_hold_logs_on_hold_by_id"
    t.index ["hold_reason_id"], name: "index_vehicle_hold_logs_on_hold_reason_id"
    t.index ["released_by_id"], name: "index_vehicle_hold_logs_on_released_by_id"
    t.index ["vehicle_id"], name: "index_vehicle_hold_logs_on_vehicle_id"
  end

  create_table "vehicle_imports", force: :cascade do |t|
    t.string "batch_no", null: false
    t.datetime "created_at", null: false
    t.integer "failed_rows", default: 0, null: false
    t.datetime "import_date", null: false
    t.bigint "imported_by_id"
    t.string "source_system", null: false
    t.string "status", default: "processing", null: false
    t.integer "success_rows", default: 0, null: false
    t.integer "total_rows", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["batch_no"], name: "index_vehicle_imports_on_batch_no", unique: true
    t.index ["imported_by_id"], name: "index_vehicle_imports_on_imported_by_id"
  end

  create_table "vehicle_inbounds", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "inbound_date", null: false
    t.string "inbound_no", null: false
    t.string "inbound_source", null: false
    t.string "inbound_type"
    t.string "status", default: "draft", null: false
    t.bigint "target_area_id"
    t.bigint "target_yard_area_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.bigint "verified_by_id"
    t.index ["inbound_no"], name: "index_vehicle_inbounds_on_inbound_no", unique: true
    t.index ["target_yard_area_id"], name: "index_vehicle_inbounds_on_target_yard_area_id"
    t.index ["vehicle_id"], name: "index_vehicle_inbounds_on_vehicle_id"
    t.index ["verified_by_id"], name: "index_vehicle_inbounds_on_verified_by_id"
  end

  create_table "vehicle_maintenance_logs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "maintenance_date"
    t.string "maintenance_type", null: false
    t.text "note"
    t.text "notes"
    t.bigint "performed_by"
    t.bigint "performed_by_id"
    t.date "performed_date"
    t.date "scheduled_date"
    t.string "status", default: "scheduled", null: false
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.index ["performed_by_id"], name: "index_vehicle_maintenance_logs_on_performed_by_id"
    t.index ["vehicle_id"], name: "index_vehicle_maintenance_logs_on_vehicle_id"
  end

  create_table "vehicle_models", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "body_type"
    t.string "brand"
    t.string "brand_name", limit: 80
    t.string "code"
    t.datetime "created_at", null: false
    t.string "display_name", limit: 120, null: false
    t.string "model_code", limit: 50, null: false
    t.string "name", limit: 120
    t.string "status", limit: 20, default: "active", null: false
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.index ["tenant_id", "model_code"], name: "index_vehicle_models_on_tenant_id_and_model_code", unique: true
    t.index ["tenant_id"], name: "index_vehicle_models_on_tenant_id"
  end

  create_table "vehicle_movements", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "destination_slot_id", null: false
    t.datetime "moved_at", null: false
    t.bigint "moved_by_id"
    t.string "movement_no", null: false
    t.string "movement_reason", null: false
    t.text "remarks"
    t.bigint "source_slot_id"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.index ["destination_slot_id"], name: "index_vehicle_movements_on_destination_slot_id"
    t.index ["moved_by_id"], name: "index_vehicle_movements_on_moved_by_id"
    t.index ["movement_no"], name: "index_vehicle_movements_on_movement_no", unique: true
    t.index ["source_slot_id"], name: "index_vehicle_movements_on_source_slot_id"
    t.index ["vehicle_id", "moved_at"], name: "index_vehicle_movements_on_vehicle_id_and_moved_at"
    t.index ["vehicle_id"], name: "index_vehicle_movements_on_vehicle_id"
  end

  create_table "vehicle_pdi_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "inspection_template_item_id", null: false
    t.text "note"
    t.text "notes"
    t.string "result_value", null: false
    t.datetime "updated_at", null: false
    t.bigint "vehicle_pdi_id", null: false
    t.index ["inspection_template_item_id"], name: "index_vehicle_pdi_items_on_inspection_template_item_id"
    t.index ["vehicle_pdi_id"], name: "index_vehicle_pdi_items_on_vehicle_pdi_id"
  end

  create_table "vehicle_pdis", force: :cascade do |t|
    t.datetime "checked_at", null: false
    t.bigint "checked_by_id"
    t.datetime "created_at", null: false
    t.bigint "inspection_template_id", null: false
    t.string "pdi_no", null: false
    t.text "remarks"
    t.string "result", null: false
    t.bigint "template_id"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.string "washing_status"
    t.index ["checked_by_id"], name: "index_vehicle_pdis_on_checked_by_id"
    t.index ["inspection_template_id"], name: "index_vehicle_pdis_on_inspection_template_id"
    t.index ["pdi_no"], name: "index_vehicle_pdis_on_pdi_no", unique: true
    t.index ["vehicle_id"], name: "index_vehicle_pdis_on_vehicle_id"
  end

  create_table "vehicle_positionings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "positioned_at", null: false
    t.bigint "positioned_by_id"
    t.string "positioning_no", null: false
    t.text "remarks"
    t.bigint "slot_id"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.bigint "yard_slot_id", null: false
    t.index ["positioned_by_id"], name: "index_vehicle_positionings_on_positioned_by_id"
    t.index ["positioning_no"], name: "index_vehicle_positionings_on_positioning_no", unique: true
    t.index ["vehicle_id"], name: "index_vehicle_positionings_on_vehicle_id"
    t.index ["yard_slot_id"], name: "index_vehicle_positionings_on_yard_slot_id"
  end

  create_table "vehicle_status_logs", force: :cascade do |t|
    t.datetime "changed_at", null: false
    t.bigint "changed_by_id"
    t.datetime "created_at", null: false
    t.bigint "from_status_id"
    t.bigint "new_status_id", null: false
    t.bigint "old_status_id"
    t.text "remarks"
    t.bigint "source_ref_id"
    t.string "source_type"
    t.bigint "to_status_id"
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.index ["changed_by_id"], name: "index_vehicle_status_logs_on_changed_by_id"
    t.index ["new_status_id"], name: "index_vehicle_status_logs_on_new_status_id"
    t.index ["old_status_id"], name: "index_vehicle_status_logs_on_old_status_id"
    t.index ["vehicle_id"], name: "index_vehicle_status_logs_on_vehicle_id"
  end

  create_table "vehicle_statuses", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "category", null: false
    t.string "category_code"
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.integer "sequence_no"
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_vehicle_statuses_on_code", unique: true
  end

  create_table "vehicle_variants", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code"
    t.string "color_code", limit: 50
    t.datetime "created_at", null: false
    t.string "engine_type"
    t.string "fuel_type"
    t.bigint "model_id"
    t.string "name"
    t.string "status", limit: 20, default: "active", null: false
    t.bigint "tenant_id", null: false
    t.string "transmission"
    t.datetime "updated_at", null: false
    t.string "variant_code", limit: 50, null: false
    t.string "variant_name", limit: 120, null: false
    t.bigint "vehicle_model_id", null: false
    t.index ["tenant_id"], name: "index_vehicle_variants_on_tenant_id"
    t.index ["vehicle_model_id", "variant_code"], name: "index_vehicle_variants_on_vehicle_model_id_and_variant_code", unique: true
    t.index ["vehicle_model_id"], name: "index_vehicle_variants_on_vehicle_model_id"
  end

  create_table "vehicles", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.bigint "color_id"
    t.datetime "created_at", null: false
    t.bigint "current_status_id", null: false
    t.bigint "current_yard_slot_id"
    t.string "engine_no"
    t.boolean "hold_flag", default: false, null: false
    t.bigint "model_id"
    t.string "outbound_status"
    t.string "pdi_status"
    t.date "production_date"
    t.bigint "source_line_id"
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36, null: false
    t.bigint "variant_id"
    t.bigint "vehicle_color_id", null: false
    t.bigint "vehicle_model_id", null: false
    t.bigint "vehicle_variant_id", null: false
    t.string "vin", null: false
    t.string "washing_status"
    t.index ["current_status_id"], name: "index_vehicles_on_current_status_id"
    t.index ["current_yard_slot_id"], name: "index_vehicles_on_current_yard_slot_id"
    t.index ["source_line_id"], name: "index_vehicles_on_source_line_id"
    t.index ["uuid"], name: "index_vehicles_on_uuid", unique: true
    t.index ["vehicle_color_id"], name: "index_vehicles_on_vehicle_color_id"
    t.index ["vehicle_model_id"], name: "index_vehicles_on_vehicle_model_id"
    t.index ["vehicle_variant_id"], name: "index_vehicles_on_vehicle_variant_id"
    t.index ["vin"], name: "index_vehicles_on_vin", unique: true
  end

  create_table "vin_rfid_bindings", force: :cascade do |t|
    t.boolean "active_flag", default: true, null: false
    t.bigint "bind_by_id"
    t.datetime "bind_date", null: false
    t.datetime "created_at", null: false
    t.bigint "rfid_tag_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "vehicle_id", null: false
    t.index ["bind_by_id"], name: "index_vin_rfid_bindings_on_bind_by_id"
    t.index ["rfid_tag_id", "active_flag"], name: "index_vin_rfid_bindings_on_rfid_tag_id_and_active_flag"
    t.index ["rfid_tag_id"], name: "index_vin_rfid_bindings_on_rfid_tag_id"
    t.index ["vehicle_id", "active_flag"], name: "index_vin_rfid_bindings_on_vehicle_id_and_active_flag"
    t.index ["vehicle_id"], name: "index_vin_rfid_bindings_on_vehicle_id"
  end

  create_table "warehouse_areas", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "area_type", null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.bigint "warehouse_id", null: false
    t.index ["warehouse_id", "code"], name: "index_warehouse_areas_on_warehouse_id_and_code", unique: true
    t.index ["warehouse_id"], name: "index_warehouse_areas_on_warehouse_id"
  end

  create_table "warehouse_locations", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.bigint "area_id"
    t.string "bin_type"
    t.decimal "capacity_qty", precision: 18, scale: 4
    t.decimal "capacity_volume", precision: 18, scale: 4
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "level_no"
    t.string "rack_no"
    t.string "row_no"
    t.datetime "updated_at", null: false
    t.bigint "warehouse_area_id"
    t.bigint "warehouse_id", null: false
    t.bigint "warehouse_zone_id"
    t.bigint "zone_id"
    t.index ["warehouse_area_id"], name: "index_warehouse_locations_on_warehouse_area_id"
    t.index ["warehouse_id", "code"], name: "index_warehouse_locations_on_warehouse_id_and_code", unique: true
    t.index ["warehouse_id"], name: "index_warehouse_locations_on_warehouse_id"
    t.index ["warehouse_zone_id"], name: "index_warehouse_locations_on_warehouse_zone_id"
  end

  create_table "warehouse_zones", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.bigint "area_id"
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.bigint "warehouse_area_id"
    t.bigint "warehouse_id", null: false
    t.string "zone_type"
    t.index ["warehouse_area_id"], name: "index_warehouse_zones_on_warehouse_area_id"
    t.index ["warehouse_id", "code"], name: "index_warehouse_zones_on_warehouse_id_and_code", unique: true
    t.index ["warehouse_id"], name: "index_warehouse_zones_on_warehouse_id"
  end

  create_table "warehouses", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.text "address"
    t.string "code", limit: 40, null: false
    t.datetime "created_at", null: false
    t.boolean "is_external"
    t.boolean "is_internal"
    t.string "name", limit: 120, null: false
    t.string "operator_name", limit: 120
    t.string "status", limit: 20, default: "active", null: false
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.string "uuid", limit: 36
    t.string "warehouse_type", limit: 30, default: "internal", null: false
    t.index ["tenant_id", "code"], name: "index_warehouses_on_tenant_id_and_code", unique: true
    t.index ["tenant_id"], name: "index_warehouses_on_tenant_id"
    t.index ["uuid"], name: "index_warehouses_on_uuid", unique: true
  end

  create_table "yard_areas", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "area_type"
    t.integer "capacity_unit"
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.string "site_code"
    t.string "site_type", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_yard_areas_on_code", unique: true
  end

  create_table "yard_rules", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", limit: 40, null: false
    t.datetime "created_at", null: false
    t.bigint "model_id"
    t.integer "priority", default: 0, null: false
    t.integer "priority_no"
    t.string "rule_code"
    t.string "rule_name"
    t.string "status", limit: 20, default: "active", null: false
    t.string "storage_constraint", limit: 100
    t.jsonb "storage_constraint_json"
    t.bigint "target_yard_zone_id"
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "variant_id"
    t.string "vehicle_model_code", limit: 50
    t.string "vehicle_variant_code", limit: 50
    t.bigint "yard_area_id"
    t.bigint "yard_id", null: false
    t.index ["model_id"], name: "index_yard_rules_on_model_id"
    t.index ["target_yard_zone_id"], name: "index_yard_rules_on_target_yard_zone_id"
    t.index ["tenant_id"], name: "index_yard_rules_on_tenant_id"
    t.index ["variant_id"], name: "index_yard_rules_on_variant_id"
    t.index ["yard_area_id"], name: "index_yard_rules_on_yard_area_id"
    t.index ["yard_id", "code"], name: "index_yard_rules_on_yard_id_and_code", unique: true
    t.index ["yard_id"], name: "index_yard_rules_on_yard_id"
  end

  create_table "yard_slots", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.integer "capacity_unit", default: 1, null: false
    t.string "code", limit: 40, null: false
    t.string "column_no"
    t.datetime "created_at", null: false
    t.string "occupancy_status", limit: 20, default: "empty", null: false
    t.integer "occupied_unit", default: 0, null: false
    t.string "row_no", limit: 30
    t.string "slot_code", limit: 40
    t.string "slot_no", limit: 30
    t.string "slot_type"
    t.string "status", limit: 20, default: "available", null: false
    t.datetime "updated_at", null: false
    t.bigint "yard_area_id"
    t.bigint "yard_zone_id", null: false
    t.index ["yard_area_id"], name: "index_yard_slots_on_yard_area_id"
    t.index ["yard_zone_id", "code"], name: "index_yard_slots_on_yard_zone_id_and_code", unique: true
    t.index ["yard_zone_id"], name: "index_yard_slots_on_yard_zone_id"
  end

  create_table "yard_stock_take_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "expected_slot_id"
    t.boolean "found_flag", default: false, null: false
    t.bigint "found_slot_id"
    t.text "notes"
    t.bigint "scanned_slot_id"
    t.bigint "system_slot_id"
    t.datetime "updated_at", null: false
    t.boolean "variance_flag", default: false, null: false
    t.bigint "vehicle_id"
    t.bigint "yard_stock_take_id", null: false
    t.index ["expected_slot_id"], name: "index_yard_stock_take_items_on_expected_slot_id"
    t.index ["found_slot_id"], name: "index_yard_stock_take_items_on_found_slot_id"
    t.index ["vehicle_id"], name: "index_yard_stock_take_items_on_vehicle_id"
    t.index ["yard_stock_take_id"], name: "index_yard_stock_take_items_on_yard_stock_take_id"
  end

  create_table "yard_stock_takes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "created_by_id"
    t.string "method", null: false
    t.bigint "performed_by"
    t.string "status", default: "draft", null: false
    t.date "stock_take_date", null: false
    t.string "stock_take_no", null: false
    t.datetime "updated_at", null: false
    t.bigint "yard_area_id", null: false
    t.index ["created_by_id"], name: "index_yard_stock_takes_on_created_by_id"
    t.index ["stock_take_no"], name: "index_yard_stock_takes_on_stock_take_no", unique: true
    t.index ["yard_area_id"], name: "index_yard_stock_takes_on_yard_area_id"
  end

  create_table "yard_zones", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.integer "capacity", default: 0, null: false
    t.integer "capacity_unit"
    t.string "code", limit: 40, null: false
    t.datetime "created_at", null: false
    t.string "name", limit: 120, null: false
    t.string "status", limit: 20, default: "active", null: false
    t.datetime "updated_at", null: false
    t.bigint "yard_area_id"
    t.bigint "yard_id", null: false
    t.string "zone_type", limit: 30, default: "general", null: false
    t.index ["yard_area_id"], name: "index_yard_zones_on_yard_area_id"
    t.index ["yard_id", "code"], name: "index_yard_zones_on_yard_id_and_code", unique: true
    t.index ["yard_id"], name: "index_yard_zones_on_yard_id"
  end

  create_table "yards", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", limit: 40, null: false
    t.datetime "created_at", null: false
    t.string "name", limit: 120, null: false
    t.string "status", limit: 20, default: "active", null: false
    t.bigint "tenant_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "warehouse_id"
    t.string "yard_type", limit: 30, default: "vehicle", null: false
    t.index ["tenant_id", "code"], name: "index_yards_on_tenant_id_and_code", unique: true
    t.index ["tenant_id"], name: "index_yards_on_tenant_id"
    t.index ["warehouse_id"], name: "index_yards_on_warehouse_id"
  end

  add_foreign_key "actual_outbounds", "car_carriers", column: "carrier_id"
  add_foreign_key "actual_outbounds", "outbound_orders"
  add_foreign_key "actual_outbounds", "users", column: "confirmed_by_id"
  add_foreign_key "approval_logs", "approval_flows"
  add_foreign_key "approval_logs", "users", column: "acted_by_id"
  add_foreign_key "approval_steps", "approval_flows"
  add_foreign_key "attachments", "users", column: "uploaded_by_id"
  add_foreign_key "audit_logs", "users"
  add_foreign_key "bastk_batches", "outbound_orders"
  add_foreign_key "bastk_batches", "users", column: "printed_by_id"
  add_foreign_key "bastk_items", "bastk_batches"
  add_foreign_key "bastk_items", "vehicles"
  add_foreign_key "car_carriers", "suppliers"
  add_foreign_key "carrier_confirmations", "car_carriers", column: "carrier_id"
  add_foreign_key "carrier_confirmations", "outbound_orders"
  add_foreign_key "carrier_invoice_headers", "car_carriers", column: "carrier_id"
  add_foreign_key "carrier_invoice_headers", "users", column: "submitted_by_id"
  add_foreign_key "carrier_invoice_items", "carrier_invoice_headers"
  add_foreign_key "carrier_invoice_items", "dealers"
  add_foreign_key "carrier_invoice_items", "outbound_orders"
  add_foreign_key "carrier_invoice_items", "vehicles"
  add_foreign_key "carriers", "tenants"
  add_foreign_key "cripple_products", "parts"
  add_foreign_key "cripple_products", "production_return_items"
  add_foreign_key "cripple_products", "reason_codes"
  add_foreign_key "cripple_products", "receipt_items"
  add_foreign_key "cripple_products", "users", column: "recorded_by_id"
  add_foreign_key "cycle_count_items", "cycle_counts"
  add_foreign_key "cycle_count_items", "inventories"
  add_foreign_key "cycle_count_items", "users", column: "counted_by_id"
  add_foreign_key "cycle_counts", "users", column: "created_by_id"
  add_foreign_key "cycle_counts", "warehouses"
  add_foreign_key "dealers", "tenants"
  add_foreign_key "delivery_orders", "outbound_orders"
  add_foreign_key "delivery_orders", "users", column: "printed_by_id"
  add_foreign_key "fssc_status_jobs", "carrier_invoice_headers"
  add_foreign_key "fssc_status_syncs", "carrier_invoice_headers"
  add_foreign_key "gate_outs", "actual_outbounds"
  add_foreign_key "gate_outs", "outbound_orders"
  add_foreign_key "gate_outs", "users", column: "verified_by_id"
  add_foreign_key "gate_outs", "vehicles"
  add_foreign_key "inspection_template_items", "inspection_templates"
  add_foreign_key "integration_jobs", "integration_endpoints"
  add_foreign_key "integration_logs", "integration_jobs"
  add_foreign_key "inventories", "inventory_statuses"
  add_foreign_key "inventories", "parts"
  add_foreign_key "inventories", "warehouse_areas"
  add_foreign_key "inventories", "warehouse_locations", column: "location_id"
  add_foreign_key "inventories", "warehouse_zones"
  add_foreign_key "inventories", "warehouses"
  add_foreign_key "inventory_lots", "inventories"
  add_foreign_key "inventory_movements", "inventories"
  add_foreign_key "inventory_movements", "parts"
  add_foreign_key "inventory_movements", "users", column: "performed_by_id"
  add_foreign_key "inventory_movements", "warehouse_locations", column: "destination_location_id"
  add_foreign_key "inventory_movements", "warehouse_locations", column: "source_location_id"
  add_foreign_key "inventory_movements", "warehouses", column: "destination_warehouse_id"
  add_foreign_key "inventory_movements", "warehouses", column: "source_warehouse_id"
  add_foreign_key "invoice_approval_logs", "carrier_invoice_headers"
  add_foreign_key "invoice_approval_logs", "users", column: "changed_by_id"
  add_foreign_key "issue_headers", "production_lines"
  add_foreign_key "issue_headers", "users", column: "issued_by_id"
  add_foreign_key "issue_items", "issue_headers"
  add_foreign_key "issue_items", "parts"
  add_foreign_key "issue_items", "production_lines", column: "destination_line_id"
  add_foreign_key "issue_items", "warehouse_locations", column: "source_location_id"
  add_foreign_key "kd_shipments", "suppliers"
  add_foreign_key "kd_shipments", "users", column: "created_by_id"
  add_foreign_key "kitting_order_items", "kitting_orders"
  add_foreign_key "kitting_order_items", "parts"
  add_foreign_key "kitting_orders", "production_lines"
  add_foreign_key "kitting_orders", "users", column: "approved_by_id"
  add_foreign_key "kitting_orders", "users", column: "requested_by_id"
  add_foreign_key "menus", "menus", column: "parent_id"
  add_foreign_key "notifications", "users"
  add_foreign_key "oem_invoice_status_logs", "carrier_invoice_headers"
  add_foreign_key "oem_invoice_status_logs", "users", column: "changed_by_id"
  add_foreign_key "outbound_order_items", "outbound_orders"
  add_foreign_key "outbound_order_items", "vehicles"
  add_foreign_key "outbound_orders", "car_carriers", column: "carrier_id"
  add_foreign_key "outbound_orders", "dealers"
  add_foreign_key "outbound_orders", "destinations"
  add_foreign_key "outbound_orders", "outbound_requests"
  add_foreign_key "outbound_orders", "users", column: "created_by_id"
  add_foreign_key "outbound_requests", "dealers"
  add_foreign_key "packing_list_headers", "kd_shipments"
  add_foreign_key "packing_list_headers", "users", column: "uploaded_by_id"
  add_foreign_key "packing_list_items", "packing_list_headers"
  add_foreign_key "packing_list_items", "parts"
  add_foreign_key "packing_list_items", "warehouses", column: "expected_warehouse_id"
  add_foreign_key "part_supplier_maps", "parts"
  add_foreign_key "part_supplier_maps", "suppliers"
  add_foreign_key "part_trace_logs", "parts"
  add_foreign_key "parts", "packaging_types"
  add_foreign_key "parts", "part_categories"
  add_foreign_key "parts", "uoms"
  add_foreign_key "picking_list_items", "parts"
  add_foreign_key "picking_list_items", "picking_lists"
  add_foreign_key "picking_list_items", "warehouse_locations", column: "source_location_id"
  add_foreign_key "picking_lists", "kitting_orders"
  add_foreign_key "picking_lists", "users", column: "created_by_id"
  add_foreign_key "picking_lists", "warehouses"
  add_foreign_key "production_return_items", "parts"
  add_foreign_key "production_return_items", "production_returns"
  add_foreign_key "production_return_items", "warehouse_locations", column: "destination_location_id"
  add_foreign_key "production_returns", "production_lines"
  add_foreign_key "production_returns", "users", column: "returned_by_id"
  add_foreign_key "putaway_items", "parts"
  add_foreign_key "putaway_items", "putaways"
  add_foreign_key "putaway_items", "receipt_items"
  add_foreign_key "putaway_items", "warehouse_locations", column: "destination_location_id"
  add_foreign_key "putaways", "users", column: "performed_by_id"
  add_foreign_key "putaways", "warehouses"
  add_foreign_key "qc_inspection_items", "qc_inspections"
  add_foreign_key "qc_inspection_items", "qc_statuses"
  add_foreign_key "qc_inspection_items", "receipt_items"
  add_foreign_key "qc_inspections", "receipts"
  add_foreign_key "qc_inspections", "users", column: "inspector_id"
  add_foreign_key "receipt_items", "inventory_statuses"
  add_foreign_key "receipt_items", "packing_list_items"
  add_foreign_key "receipt_items", "parts"
  add_foreign_key "receipt_items", "qc_statuses"
  add_foreign_key "receipt_items", "receipts"
  add_foreign_key "receipts", "suppliers"
  add_foreign_key "receipts", "users", column: "received_by_id"
  add_foreign_key "receipts", "users", column: "submitted_by_id"
  add_foreign_key "receipts", "warehouses"
  add_foreign_key "repair_actions", "repair_requests"
  add_foreign_key "repair_actions", "users", column: "performed_by_id"
  add_foreign_key "repair_requests", "users", column: "requested_by_id"
  add_foreign_key "repair_requests", "vehicle_damages"
  add_foreign_key "repair_requests", "vehicles"
  add_foreign_key "rfid_handheld_events", "users", column: "operator_id"
  add_foreign_key "rfid_tag_lifecycle_logs", "rfid_tags"
  add_foreign_key "rfid_tag_lifecycle_logs", "users", column: "action_by_id"
  add_foreign_key "rfid_tags", "tenants"
  add_foreign_key "role_accesses", "roles"
  add_foreign_key "role_menu_accesses", "menus"
  add_foreign_key "role_menu_accesses", "roles"
  add_foreign_key "role_permissions", "permissions"
  add_foreign_key "role_permissions", "roles"
  add_foreign_key "shortages", "parts"
  add_foreign_key "stock_adjustment_items", "inventories"
  add_foreign_key "stock_adjustment_items", "stock_adjustments"
  add_foreign_key "stock_adjustments", "reason_codes"
  add_foreign_key "stock_adjustments", "users", column: "approved_by_id"
  add_foreign_key "stock_adjustments", "users", column: "requested_by_id"
  add_foreign_key "stock_adjustments", "warehouses"
  add_foreign_key "stock_opname_items", "inventories"
  add_foreign_key "stock_opname_items", "stock_opnames"
  add_foreign_key "stock_opnames", "users", column: "approved_by_id"
  add_foreign_key "stock_opnames", "users", column: "created_by_id"
  add_foreign_key "stock_opnames", "warehouses"
  add_foreign_key "storage_locations", "tenants"
  add_foreign_key "storage_locations", "warehouses"
  add_foreign_key "supplier_delivery_photos", "supplier_delivery_updates"
  add_foreign_key "supplier_delivery_updates", "car_carriers", column: "carrier_id"
  add_foreign_key "supplier_delivery_updates", "delivery_orders"
  add_foreign_key "supplier_delivery_updates", "outbound_orders"
  add_foreign_key "supplier_delivery_updates", "users", column: "updated_by_id"
  add_foreign_key "tenant_settings", "tenants"
  add_foreign_key "transfer_items", "parts"
  add_foreign_key "transfer_items", "transfers"
  add_foreign_key "transfer_items", "warehouse_locations", column: "destination_location_id"
  add_foreign_key "transfer_items", "warehouse_locations", column: "source_location_id"
  add_foreign_key "transfers", "reason_codes"
  add_foreign_key "transfers", "users", column: "created_by_id"
  add_foreign_key "transfers", "warehouses", column: "destination_warehouse_id"
  add_foreign_key "transfers", "warehouses", column: "source_warehouse_id"
  add_foreign_key "user_roles", "roles"
  add_foreign_key "user_roles", "users", column: "assigned_by_id"
  add_foreign_key "vehicle_damages", "damage_types"
  add_foreign_key "vehicle_damages", "users", column: "reported_by_id"
  add_foreign_key "vehicle_damages", "vehicles"
  add_foreign_key "vehicle_handovers", "production_lines", column: "source_line_id"
  add_foreign_key "vehicle_handovers", "users", column: "received_by_id"
  add_foreign_key "vehicle_handovers", "vehicles"
  add_foreign_key "vehicle_handovers", "yard_areas", column: "target_yard_area_id"
  add_foreign_key "vehicle_hold_logs", "hold_reasons"
  add_foreign_key "vehicle_hold_logs", "users", column: "hold_by_id"
  add_foreign_key "vehicle_hold_logs", "users", column: "released_by_id"
  add_foreign_key "vehicle_hold_logs", "vehicles"
  add_foreign_key "vehicle_imports", "users", column: "imported_by_id"
  add_foreign_key "vehicle_inbounds", "users", column: "verified_by_id"
  add_foreign_key "vehicle_inbounds", "vehicles"
  add_foreign_key "vehicle_inbounds", "yard_areas", column: "target_yard_area_id"
  add_foreign_key "vehicle_maintenance_logs", "users", column: "performed_by_id"
  add_foreign_key "vehicle_maintenance_logs", "vehicles"
  add_foreign_key "vehicle_models", "tenants"
  add_foreign_key "vehicle_movements", "users", column: "moved_by_id"
  add_foreign_key "vehicle_movements", "vehicles"
  add_foreign_key "vehicle_movements", "yard_slots", column: "destination_slot_id"
  add_foreign_key "vehicle_movements", "yard_slots", column: "source_slot_id"
  add_foreign_key "vehicle_pdi_items", "inspection_template_items"
  add_foreign_key "vehicle_pdi_items", "vehicle_pdis"
  add_foreign_key "vehicle_pdis", "inspection_templates"
  add_foreign_key "vehicle_pdis", "users", column: "checked_by_id"
  add_foreign_key "vehicle_pdis", "vehicles"
  add_foreign_key "vehicle_positionings", "users", column: "positioned_by_id"
  add_foreign_key "vehicle_positionings", "vehicles"
  add_foreign_key "vehicle_positionings", "yard_slots"
  add_foreign_key "vehicle_status_logs", "users", column: "changed_by_id"
  add_foreign_key "vehicle_status_logs", "vehicle_statuses", column: "new_status_id"
  add_foreign_key "vehicle_status_logs", "vehicle_statuses", column: "old_status_id"
  add_foreign_key "vehicle_status_logs", "vehicles"
  add_foreign_key "vehicle_variants", "tenants"
  add_foreign_key "vehicle_variants", "vehicle_models"
  add_foreign_key "vehicles", "production_lines", column: "source_line_id"
  add_foreign_key "vehicles", "vehicle_colors"
  add_foreign_key "vehicles", "vehicle_models"
  add_foreign_key "vehicles", "vehicle_statuses", column: "current_status_id"
  add_foreign_key "vehicles", "vehicle_variants"
  add_foreign_key "vehicles", "yard_slots", column: "current_yard_slot_id"
  add_foreign_key "vin_rfid_bindings", "rfid_tags"
  add_foreign_key "vin_rfid_bindings", "users", column: "bind_by_id"
  add_foreign_key "vin_rfid_bindings", "vehicles"
  add_foreign_key "warehouse_areas", "warehouses"
  add_foreign_key "warehouse_locations", "warehouse_areas"
  add_foreign_key "warehouse_locations", "warehouse_zones"
  add_foreign_key "warehouse_locations", "warehouses"
  add_foreign_key "warehouse_zones", "warehouse_areas"
  add_foreign_key "warehouse_zones", "warehouses"
  add_foreign_key "warehouses", "tenants"
  add_foreign_key "yard_rules", "tenants"
  add_foreign_key "yard_rules", "vehicle_models", column: "model_id"
  add_foreign_key "yard_rules", "vehicle_variants", column: "variant_id"
  add_foreign_key "yard_rules", "yard_areas"
  add_foreign_key "yard_rules", "yard_zones", column: "target_yard_zone_id"
  add_foreign_key "yard_rules", "yards"
  add_foreign_key "yard_slots", "yard_areas"
  add_foreign_key "yard_slots", "yard_zones"
  add_foreign_key "yard_stock_take_items", "vehicles"
  add_foreign_key "yard_stock_take_items", "yard_slots", column: "expected_slot_id"
  add_foreign_key "yard_stock_take_items", "yard_slots", column: "found_slot_id"
  add_foreign_key "yard_stock_take_items", "yard_stock_takes"
  add_foreign_key "yard_stock_takes", "users", column: "created_by_id"
  add_foreign_key "yard_stock_takes", "yard_areas"
  add_foreign_key "yard_zones", "yard_areas"
  add_foreign_key "yard_zones", "yards"
  add_foreign_key "yards", "tenants"
  add_foreign_key "yards", "warehouses"
end
