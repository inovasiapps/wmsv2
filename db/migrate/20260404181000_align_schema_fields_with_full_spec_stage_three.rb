class AlignSchemaFieldsWithFullSpecStageThree < ActiveRecord::Migration[8.1]
  class MigrationRecord < ActiveRecord::Base
    self.abstract_class = true
  end

  TABLE_MODELS = {
    "reason_codes" => Class.new(MigrationRecord),
    "packing_list_headers" => Class.new(MigrationRecord),
    "transfers" => Class.new(MigrationRecord),
    "stock_adjustment_items" => Class.new(MigrationRecord),
    "cycle_count_items" => Class.new(MigrationRecord),
    "stock_opname_items" => Class.new(MigrationRecord),
    "vehicle_handovers" => Class.new(MigrationRecord),
    "vehicle_damages" => Class.new(MigrationRecord),
    "repair_requests" => Class.new(MigrationRecord),
    "yard_stock_take_items" => Class.new(MigrationRecord),
    "vehicle_maintenance_logs" => Class.new(MigrationRecord),
    "outbound_requests" => Class.new(MigrationRecord),
    "actual_outbounds" => Class.new(MigrationRecord),
    "supplier_delivery_updates" => Class.new(MigrationRecord),
    "carrier_invoice_headers" => Class.new(MigrationRecord),
    "oem_invoice_status_logs" => Class.new(MigrationRecord),
    "yard_areas" => Class.new(MigrationRecord),
    "yard_rules" => Class.new(MigrationRecord),
    "vehicle_statuses" => Class.new(MigrationRecord)
  }.freeze

  TABLE_MODELS.each do |table_name, klass|
    klass.table_name = table_name
    klass.inheritance_column = :_type_disabled
  end

  def up
    add_stage_three_columns
    backfill_stage_three_columns
  end

  def down
    raise ActiveRecord::IrreversibleMigration, "Stage three alignment is additive and should not be rolled back automatically."
  end

  private

  def add_stage_three_columns
    add_column :reason_codes, :module, :string unless column_exists?(:reason_codes, :module)

    add_column :packing_list_headers, :shipment_id, :bigint unless column_exists?(:packing_list_headers, :shipment_id)

    add_column :transfers, :performed_by, :bigint unless column_exists?(:transfers, :performed_by)

    add_column :stock_adjustment_items, :remarks, :text unless column_exists?(:stock_adjustment_items, :remarks)

    add_column :cycle_count_items, :counted_qty, :decimal, precision: 18, scale: 4 unless column_exists?(:cycle_count_items, :counted_qty)

    add_column :stock_opname_items, :counted_qty, :decimal, precision: 18, scale: 4 unless column_exists?(:stock_opname_items, :counted_qty)

    add_column :vehicle_handovers, :received_by, :bigint unless column_exists?(:vehicle_handovers, :received_by)

    add_column :vehicle_damages, :photo_count, :integer, null: false, default: 0 unless column_exists?(:vehicle_damages, :photo_count)

    add_column :repair_requests, :requested_by, :bigint unless column_exists?(:repair_requests, :requested_by)

    add_column :yard_stock_take_items, :found_slot_id, :bigint unless column_exists?(:yard_stock_take_items, :found_slot_id)
    add_column :yard_stock_take_items, :found_flag, :boolean, null: false, default: false unless column_exists?(:yard_stock_take_items, :found_flag)

    add_column :vehicle_maintenance_logs, :performed_by, :bigint unless column_exists?(:vehicle_maintenance_logs, :performed_by)

    add_column :outbound_requests, :request_source, :string unless column_exists?(:outbound_requests, :request_source)

    add_column :actual_outbounds, :gate_out_date, :datetime unless column_exists?(:actual_outbounds, :gate_out_date)

    add_column :supplier_delivery_updates, :final_submit_flag, :boolean, null: false, default: false unless column_exists?(:supplier_delivery_updates, :final_submit_flag)

    add_column :carrier_invoice_headers, :approved_by, :bigint unless column_exists?(:carrier_invoice_headers, :approved_by)
    add_column :carrier_invoice_headers, :approved_at, :datetime unless column_exists?(:carrier_invoice_headers, :approved_at)

    add_column :oem_invoice_status_logs, :status_code, :string unless column_exists?(:oem_invoice_status_logs, :status_code)

    add_column :yard_areas, :site_code, :string unless column_exists?(:yard_areas, :site_code)

    add_column :yard_rules, :storage_constraint, :string unless column_exists?(:yard_rules, :storage_constraint)

    add_column :vehicle_statuses, :category_code, :string unless column_exists?(:vehicle_statuses, :category_code)
  end

  def backfill_stage_three_columns
    backfill("reason_codes") { |row| row.module = row.module_code }
    backfill("packing_list_headers") { |row| row.shipment_id = row.kd_shipment_id }
    backfill("transfers") { |row| row.performed_by = row.created_by_id }
    backfill("stock_adjustment_items") { |row| row.remarks = row.notes }
    backfill("cycle_count_items") { |row| row.counted_qty = row.count_qty }
    backfill("stock_opname_items") { |row| row.counted_qty = row.final_qty || row.count_qty_2 || row.count_qty_1 }
    backfill("vehicle_handovers") { |row| row.received_by = row.received_by_id }
    backfill("repair_requests") { |row| row.requested_by = row.requested_by_id }
    backfill("yard_stock_take_items") do |row|
      row.found_slot_id = row.scanned_slot_id if row.respond_to?(:scanned_slot_id)
      row.found_flag = row.vehicle_id.present?
    end
    backfill("vehicle_maintenance_logs") { |row| row.performed_by = row.performed_by_id }
    backfill("outbound_requests") { |row| row.request_source = row.source_system }
    backfill("actual_outbounds") { |row| row.gate_out_date = row.actual_outbound_date }
    backfill("supplier_delivery_updates") { |row| row.final_submit_flag = row.final_submitted_flag }
    backfill("carrier_invoice_headers") do |row|
      if row.status.to_s == "approved"
        row.approved_by = row.submitted_by_id
        row.approved_at = row.updated_at
      end
    end
    backfill("oem_invoice_status_logs") { |row| row.status_code = row.new_status || row.status }
    backfill("yard_areas") { |row| row.site_code = row.code }
    backfill("vehicle_statuses") { |row| row.category_code = row.category }
    backfill("yard_rules") do |row|
      if row.respond_to?(:storage_constraint_json) && row.storage_constraint.blank? && row.storage_constraint_json.present?
        row.storage_constraint = row.storage_constraint_json["legacy_constraint"] || row.storage_constraint_json["rule"]
      end
    end
  end

  def backfill(table_name)
    model = TABLE_MODELS.fetch(table_name)
    model.reset_column_information
    model.find_each do |row|
      yield(row)
      row.save! if row.changed?
    end
  end
end
