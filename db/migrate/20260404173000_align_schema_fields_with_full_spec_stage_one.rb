class AlignSchemaFieldsWithFullSpecStageOne < ActiveRecord::Migration[8.1]
  class MigrationRecord < ActiveRecord::Base
    self.abstract_class = true
  end

  TABLE_MODELS = {
    "uoms" => Class.new(MigrationRecord),
    "warehouse_zones" => Class.new(MigrationRecord),
    "inventory_statuses" => Class.new(MigrationRecord),
    "packing_list_items" => Class.new(MigrationRecord),
    "putaway_items" => Class.new(MigrationRecord),
    "cycle_count_items" => Class.new(MigrationRecord),
    "stock_opname_items" => Class.new(MigrationRecord),
    "picking_list_items" => Class.new(MigrationRecord),
    "issue_items" => Class.new(MigrationRecord),
    "production_return_items" => Class.new(MigrationRecord),
    "shortages" => Class.new(MigrationRecord),
    "vehicle_colors" => Class.new(MigrationRecord),
    "vehicle_statuses" => Class.new(MigrationRecord),
    "vehicle_inbounds" => Class.new(MigrationRecord),
    "vehicle_positionings" => Class.new(MigrationRecord),
    "vehicle_pdis" => Class.new(MigrationRecord),
    "repair_actions" => Class.new(MigrationRecord),
    "yard_stock_takes" => Class.new(MigrationRecord),
    "yard_stock_take_items" => Class.new(MigrationRecord),
    "vehicle_maintenance_logs" => Class.new(MigrationRecord),
    "outbound_requests" => Class.new(MigrationRecord),
    "gate_outs" => Class.new(MigrationRecord),
    "supplier_delivery_updates" => Class.new(MigrationRecord),
    "invoice_approval_logs" => Class.new(MigrationRecord),
    "oem_invoice_status_logs" => Class.new(MigrationRecord),
    "yard_areas" => Class.new(MigrationRecord),
    "dealers" => Class.new(MigrationRecord),
    "car_carriers" => Class.new(MigrationRecord),
    "destinations" => Class.new(MigrationRecord),
    "yard_rules" => Class.new(MigrationRecord)
  }.freeze

  TABLE_MODELS.each do |table_name, klass|
    klass.table_name = table_name
    klass.inheritance_column = :_type_disabled
  end

  def up
    align_reference_and_quantity_fields
    align_vehicle_and_yard_fields
    align_partner_and_document_fields
    backfill_alignment_fields
  end

  def down
    raise ActiveRecord::IrreversibleMigration, "Stage one alignment keeps compatibility columns and should not be rolled back automatically."
  end

  private

  def align_reference_and_quantity_fields
    add_column :uoms, :description, :text unless column_exists?(:uoms, :description)
    add_column :warehouse_zones, :zone_type, :string unless column_exists?(:warehouse_zones, :zone_type)
    add_column :inventory_statuses, :usable_flag, :boolean unless column_exists?(:inventory_statuses, :usable_flag)
    add_column :packing_list_items, :qty, :decimal, precision: 18, scale: 4 unless column_exists?(:packing_list_items, :qty)
    add_column :packing_list_items, :uom, :string unless column_exists?(:packing_list_items, :uom)
    add_column :putaway_items, :location_id, :bigint unless column_exists?(:putaway_items, :location_id)
    add_column :putaway_items, :qty, :decimal, precision: 18, scale: 4 unless column_exists?(:putaway_items, :qty)
    add_column :cycle_count_items, :counted_qty, :decimal, precision: 18, scale: 4 unless column_exists?(:cycle_count_items, :counted_qty)
    add_column :cycle_count_items, :recount_flag, :boolean, null: false, default: false unless column_exists?(:cycle_count_items, :recount_flag)
    add_column :stock_opname_items, :counted_qty, :decimal, precision: 18, scale: 4 unless column_exists?(:stock_opname_items, :counted_qty)
    add_column :stock_opname_items, :recount_count, :integer, null: false, default: 0 unless column_exists?(:stock_opname_items, :recount_count)
    add_column :picking_list_items, :suggested_qty, :decimal, precision: 18, scale: 4 unless column_exists?(:picking_list_items, :suggested_qty)
    add_column :issue_items, :issue_id, :bigint unless column_exists?(:issue_items, :issue_id)
    add_column :production_return_items, :target_location_id, :bigint unless column_exists?(:production_return_items, :target_location_id)
    add_column :shortages, :source_module, :string unless column_exists?(:shortages, :source_module)
    add_column :shortages, :source_ref_id, :bigint unless column_exists?(:shortages, :source_ref_id)
    add_column :shortages, :required_qty, :decimal, precision: 18, scale: 4 unless column_exists?(:shortages, :required_qty)
    add_column :shortages, :available_qty, :decimal, precision: 18, scale: 4 unless column_exists?(:shortages, :available_qty)
  end

  def align_vehicle_and_yard_fields
    add_column :vehicle_colors, :color_hex, :string unless column_exists?(:vehicle_colors, :color_hex)
    add_column :vehicle_statuses, :sequence_no, :integer unless column_exists?(:vehicle_statuses, :sequence_no)
    add_column :vehicle_inbounds, :inbound_type, :string unless column_exists?(:vehicle_inbounds, :inbound_type)
    add_column :vehicle_inbounds, :target_area_id, :bigint unless column_exists?(:vehicle_inbounds, :target_area_id)
    add_column :vehicle_positionings, :slot_id, :bigint unless column_exists?(:vehicle_positionings, :slot_id)
    add_column :vehicle_pdis, :template_id, :bigint unless column_exists?(:vehicle_pdis, :template_id)
    add_column :repair_actions, :action_note, :text unless column_exists?(:repair_actions, :action_note)
    add_column :repair_actions, :repaired_by, :bigint unless column_exists?(:repair_actions, :repaired_by)
    add_column :yard_stock_takes, :performed_by, :bigint unless column_exists?(:yard_stock_takes, :performed_by)
    add_column :yard_stock_take_items, :system_slot_id, :bigint unless column_exists?(:yard_stock_take_items, :system_slot_id)
    add_column :yard_stock_take_items, :scanned_slot_id, :bigint unless column_exists?(:yard_stock_take_items, :scanned_slot_id)
    add_column :vehicle_maintenance_logs, :maintenance_date, :datetime unless column_exists?(:vehicle_maintenance_logs, :maintenance_date)
    add_column :vehicle_maintenance_logs, :note, :text unless column_exists?(:vehicle_maintenance_logs, :note)
    add_column :yard_areas, :area_type, :string unless column_exists?(:yard_areas, :area_type)
    add_column :yard_rules, :rule_code, :string unless column_exists?(:yard_rules, :rule_code)
  end

  def align_partner_and_document_fields
    add_column :dealers, :city, :string unless column_exists?(:dealers, :city)
    add_column :dealers, :province, :string unless column_exists?(:dealers, :province)
    add_column :car_carriers, :email, :string unless column_exists?(:car_carriers, :email)
    add_column :destinations, :address, :text unless column_exists?(:destinations, :address)
    add_column :outbound_requests, :request_source, :string unless column_exists?(:outbound_requests, :request_source)
    add_column :gate_outs, :gate_out_date, :datetime unless column_exists?(:gate_outs, :gate_out_date)
    add_column :gate_outs, :confirmed_by, :bigint unless column_exists?(:gate_outs, :confirmed_by)
    add_column :supplier_delivery_updates, :delivery_no, :string unless column_exists?(:supplier_delivery_updates, :delivery_no)
    add_column :supplier_delivery_updates, :final_submit_flag, :boolean, null: false, default: false unless column_exists?(:supplier_delivery_updates, :final_submit_flag)
    add_column :supplier_delivery_updates, :submitted_by, :bigint unless column_exists?(:supplier_delivery_updates, :submitted_by)
    add_column :invoice_approval_logs, :action, :string unless column_exists?(:invoice_approval_logs, :action)
    add_column :invoice_approval_logs, :action_at, :datetime unless column_exists?(:invoice_approval_logs, :action_at)
    add_column :invoice_approval_logs, :action_by, :bigint unless column_exists?(:invoice_approval_logs, :action_by)
    add_column :invoice_approval_logs, :remarks, :text unless column_exists?(:invoice_approval_logs, :remarks)
    add_column :oem_invoice_status_logs, :old_status, :string unless column_exists?(:oem_invoice_status_logs, :old_status)
    add_column :oem_invoice_status_logs, :new_status, :string unless column_exists?(:oem_invoice_status_logs, :new_status)
  end

  def backfill_alignment_fields
    backfill("inventory_statuses") { |row| row.usable_flag = row.available_flag if row.respond_to?(:available_flag) }
    backfill("packing_list_items") { |row| row.qty = row.expected_qty; row.uom = row.uom_code }
    backfill("putaway_items") { |row| row.location_id = row.destination_location_id; row.qty = row.putaway_qty }
    backfill("cycle_count_items") { |row| row.counted_qty = row.count_qty; row.recount_flag = row.status.to_s != "match" }
    backfill("stock_opname_items") { |row| row.counted_qty = row.final_qty || row.count_qty_2 || row.count_qty_1; row.recount_count = [row.count_qty_2.present?, row.count_qty_1.present?].count(true) - 1 }
    backfill("picking_list_items") { |row| row.suggested_qty = row.required_qty }
    backfill("issue_items") { |row| row.issue_id = row.issue_header_id }
    backfill("production_return_items") { |row| row.target_location_id = row.destination_location_id }
    backfill("shortages") { |row| row.source_module = row.source_type; row.source_ref_id = row.source_id; row.required_qty = row.expected_qty; row.available_qty = row.actual_qty }
    backfill("vehicle_statuses") { |row| row.sequence_no ||= vehicle_status_sequence_for(row.code) }
    backfill("vehicle_inbounds") { |row| row.inbound_type = row.inbound_source; row.target_area_id = row.target_yard_area_id }
    backfill("vehicle_positionings") { |row| row.slot_id = row.yard_slot_id }
    backfill("vehicle_pdis") { |row| row.template_id = row.inspection_template_id }
    backfill("repair_actions") { |row| row.action_note = row.action_notes; row.repaired_by = row.performed_by_id }
    backfill("yard_stock_takes") { |row| row.performed_by = row.created_by_id }
    backfill("yard_stock_take_items") { |row| row.system_slot_id = row.expected_slot_id; row.scanned_slot_id = row.found_slot_id }
    backfill("vehicle_maintenance_logs") { |row| row.maintenance_date = row.performed_date || row.scheduled_date; row.note = row.notes }
    backfill("yard_areas") { |row| row.area_type = row.site_type }
    backfill("yard_rules") { |row| row.rule_code = row.code }
    backfill("outbound_requests") { |row| row.request_source = row.source_system }
    backfill("gate_outs") { |row| row.gate_out_date = row.gate_out_time; row.confirmed_by = row.verified_by_id }
    backfill("supplier_delivery_updates") { |row| row.delivery_no = row.delivery_update_no; row.final_submit_flag = row.final_submitted_flag; row.submitted_by = row.updated_by_id }
    backfill("invoice_approval_logs") do |row|
      row.action ||= row.new_status
      row.action_at ||= row.changed_at
      row.action_by ||= row.changed_by_id
      row.remarks ||= row.notes
    end
    backfill("oem_invoice_status_logs") { |row| row.new_status ||= row.status }
    backfill("warehouse_zones") { |row| row.zone_type ||= "storage" }
  end

  def backfill(table_name)
    model = TABLE_MODELS.fetch(table_name)
    model.reset_column_information
    model.find_each do |row|
      yield(row)
      row.save! if row.changed?
    end
  end

  def vehicle_status_sequence_for(code)
    {
      "CREATED" => 1,
      "IMPORTED" => 2,
      "YARD_IN" => 3,
      "PARKED" => 4,
      "HOLD" => 5,
      "READY" => 6,
      "LOADED" => 7,
      "OUT" => 8
    }[code.to_s.upcase]
  end
end
