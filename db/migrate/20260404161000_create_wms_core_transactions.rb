class CreateWmsCoreTransactions < ActiveRecord::Migration[8.1]
  def change
    create_kd_shipments
    create_packing_lists
    create_receipts
    create_qc
    create_putaways
    create_inventories
    create_transfers
    create_stock_controls
    create_production_supply
    create_exception_tracking
  end

  private

  def create_kd_shipments
    create_table :kd_shipments do |t|
      t.string :uuid, limit: 36, null: false
      t.string :shipment_no, null: false
      t.string :shipment_type, default: "import"
      t.string :source_ref_no
      t.references :supplier, foreign_key: true
      t.string :vessel_name
      t.date :shipment_date
      t.date :eta_date
      t.date :etd_date
      t.date :arrival_date
      t.string :source_system
      t.string :status, null: false, default: "draft"
      t.references :created_by, foreign_key: { to_table: :users }
      t.timestamps
    end

    add_index :kd_shipments, :uuid, unique: true
    add_index :kd_shipments, :shipment_no, unique: true
  end

  def create_packing_lists
    create_table :packing_list_headers do |t|
      t.references :kd_shipment, foreign_key: true
      t.string :packing_list_no, null: false
      t.date :packing_date
      t.string :source_system
      t.string :import_file_name
      t.string :import_status, null: false, default: "draft"
      t.references :uploaded_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :packing_list_headers, :packing_list_no, unique: true

    create_table :packing_list_items do |t|
      t.references :packing_list_header, null: false, foreign_key: true
      t.integer :line_no, null: false, default: 1
      t.string :case_mark_no, null: false
      t.string :parent_case_mark_no
      t.string :packaging_level
      t.references :part, foreign_key: true
      t.string :part_no, null: false
      t.string :part_name
      t.decimal :expected_qty, precision: 18, scale: 4, null: false, default: 0
      t.string :uom_code
      t.references :expected_warehouse, foreign_key: { to_table: :warehouses }
      t.string :expected_location_code
      t.text :remarks
      t.timestamps
    end
    add_index :packing_list_items, %i[packing_list_header_id line_no], unique: true, name: "index_packing_list_items_on_header_and_line"
    add_index :packing_list_items, :case_mark_no
  end

  def create_receipts
    create_table :receipts do |t|
      t.string :uuid, limit: 36, null: false
      t.string :receipt_no, null: false
      t.references :warehouse, null: false, foreign_key: true
      t.string :receipt_type, null: false
      t.string :source_type, null: false
      t.string :source_ref_no
      t.references :supplier, foreign_key: true
      t.datetime :receipt_date, null: false
      t.string :status, null: false, default: "draft"
      t.text :remarks
      t.references :received_by, foreign_key: { to_table: :users }
      t.datetime :submitted_at
      t.references :submitted_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :receipts, :uuid, unique: true
    add_index :receipts, :receipt_no, unique: true

    create_table :receipt_items do |t|
      t.references :receipt, null: false, foreign_key: true
      t.references :packing_list_item, foreign_key: true
      t.integer :line_no, null: false, default: 1
      t.references :part, null: false, foreign_key: true
      t.string :case_mark_no, null: false
      t.decimal :expected_qty, precision: 18, scale: 4, default: 0, null: false
      t.decimal :received_qty, precision: 18, scale: 4, default: 0, null: false
      t.decimal :damaged_qty, precision: 18, scale: 4, default: 0, null: false
      t.decimal :shortage_qty, precision: 18, scale: 4, default: 0, null: false
      t.references :qc_status, foreign_key: true
      t.references :inventory_status, foreign_key: true
      t.boolean :unpack_required, null: false, default: false
      t.text :remarks
      t.timestamps
    end
    add_index :receipt_items, :case_mark_no
  end

  def create_qc
    create_table :qc_inspections do |t|
      t.string :uuid, limit: 36, null: false
      t.string :qc_no, null: false
      t.references :receipt, null: false, foreign_key: true
      t.datetime :inspection_date, null: false
      t.string :result, null: false, default: "pending"
      t.references :inspector, null: false, foreign_key: { to_table: :users }
      t.text :remarks
      t.string :status, null: false, default: "draft"
      t.timestamps
    end
    add_index :qc_inspections, :uuid, unique: true
    add_index :qc_inspections, :qc_no, unique: true

    create_table :qc_inspection_items do |t|
      t.references :qc_inspection, null: false, foreign_key: true
      t.references :receipt_item, null: false, foreign_key: true
      t.decimal :accepted_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :rejected_qty, precision: 18, scale: 4, null: false, default: 0
      t.references :qc_status, null: false, foreign_key: true
      t.text :notes
      t.timestamps
    end
  end

  def create_putaways
    create_table :putaways do |t|
      t.string :uuid, limit: 36, null: false
      t.string :putaway_no, null: false
      t.references :warehouse, null: false, foreign_key: true
      t.datetime :putaway_date, null: false
      t.string :status, null: false, default: "draft"
      t.references :performed_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :putaways, :uuid, unique: true
    add_index :putaways, :putaway_no, unique: true

    create_table :putaway_items do |t|
      t.references :putaway, null: false, foreign_key: true
      t.references :receipt_item, null: false, foreign_key: true
      t.references :part, null: false, foreign_key: true
      t.string :case_mark_no, null: false
      t.references :destination_location, null: false, foreign_key: { to_table: :warehouse_locations }
      t.decimal :putaway_qty, precision: 18, scale: 4, null: false, default: 0
      t.text :remarks
      t.timestamps
    end
  end

  def create_inventories
    create_table :inventories do |t|
      t.references :part, null: false, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.references :warehouse_area, foreign_key: true
      t.references :warehouse_zone, foreign_key: true
      t.references :location, null: false, foreign_key: { to_table: :warehouse_locations }
      t.string :case_mark_no
      t.string :lot_no
      t.string :serial_no
      t.references :inventory_status, null: false, foreign_key: true
      t.decimal :qty_on_hand, precision: 18, scale: 4, null: false, default: 0
      t.decimal :qty_available, precision: 18, scale: 4, null: false, default: 0
      t.decimal :qty_reserved, precision: 18, scale: 4, null: false, default: 0
      t.decimal :qty_blocked, precision: 18, scale: 4, null: false, default: 0
      t.decimal :qty_damaged, precision: 18, scale: 4, null: false, default: 0
      t.datetime :received_at
      t.date :expiry_date
      t.timestamps
    end
    add_index :inventories, %i[part_id location_id inventory_status_id], name: "index_inventories_on_part_location_status"
    add_index :inventories, :case_mark_no
    add_index :inventories, :lot_no

    create_table :inventory_lots do |t|
      t.references :inventory, null: false, foreign_key: true
      t.string :lot_no, null: false
      t.date :manufacture_date
      t.date :expiry_date
      t.decimal :qty, precision: 18, scale: 4, null: false, default: 0
      t.timestamps
    end
    add_index :inventory_lots, :lot_no

    create_table :inventory_movements do |t|
      t.string :uuid, limit: 36, null: false
      t.string :movement_no, null: false
      t.string :movement_type, null: false
      t.string :reference_type, null: false
      t.bigint :reference_id, null: false
      t.references :part, null: false, foreign_key: true
      t.references :inventory, foreign_key: true
      t.references :source_warehouse, foreign_key: { to_table: :warehouses }
      t.references :source_location, foreign_key: { to_table: :warehouse_locations }
      t.references :destination_warehouse, foreign_key: { to_table: :warehouses }
      t.references :destination_location, foreign_key: { to_table: :warehouse_locations }
      t.string :case_mark_no
      t.string :lot_no
      t.decimal :qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :balance_after, precision: 18, scale: 4
      t.datetime :movement_at, null: false
      t.references :performed_by, foreign_key: { to_table: :users }
      t.text :remarks
      t.timestamps
    end
    add_index :inventory_movements, :uuid, unique: true
    add_index :inventory_movements, :movement_no, unique: true
    add_index :inventory_movements, %i[part_id movement_at]
  end

  def create_transfers
    create_table :transfers do |t|
      t.string :transfer_no, null: false
      t.string :transfer_type, null: false
      t.references :source_warehouse, null: false, foreign_key: { to_table: :warehouses }
      t.references :destination_warehouse, null: false, foreign_key: { to_table: :warehouses }
      t.datetime :transfer_date, null: false
      t.references :reason_code, foreign_key: true
      t.string :status, null: false, default: "draft"
      t.references :created_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :transfers, :transfer_no, unique: true

    create_table :transfer_items do |t|
      t.references :transfer, null: false, foreign_key: true
      t.references :part, null: false, foreign_key: true
      t.string :case_mark_no
      t.string :lot_no
      t.references :source_location, null: false, foreign_key: { to_table: :warehouse_locations }
      t.references :destination_location, null: false, foreign_key: { to_table: :warehouse_locations }
      t.decimal :qty, precision: 18, scale: 4, null: false, default: 0
      t.text :remarks
      t.timestamps
    end
  end

  def create_stock_controls
    create_table :stock_adjustments do |t|
      t.string :adjustment_no, null: false
      t.references :warehouse, null: false, foreign_key: true
      t.datetime :adjustment_date, null: false
      t.references :reason_code, null: false, foreign_key: true
      t.string :status, null: false, default: "draft"
      t.references :requested_by, null: false, foreign_key: { to_table: :users }
      t.references :approved_by, foreign_key: { to_table: :users }
      t.datetime :approved_at
      t.text :remarks
      t.timestamps
    end
    add_index :stock_adjustments, :adjustment_no, unique: true

    create_table :stock_adjustment_items do |t|
      t.references :stock_adjustment, null: false, foreign_key: true
      t.references :inventory, null: false, foreign_key: true
      t.decimal :system_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :actual_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :variance_qty, precision: 18, scale: 4, null: false, default: 0
      t.text :notes
      t.timestamps
    end

    create_table :cycle_counts do |t|
      t.string :count_no, null: false
      t.references :warehouse, null: false, foreign_key: true
      t.string :scope_type, null: false
      t.bigint :scope_ref_id
      t.date :schedule_date, null: false
      t.date :count_date
      t.string :status, null: false, default: "scheduled"
      t.references :created_by, null: false, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :cycle_counts, :count_no, unique: true

    create_table :cycle_count_items do |t|
      t.references :cycle_count, null: false, foreign_key: true
      t.references :inventory, null: false, foreign_key: true
      t.decimal :system_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :count_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :variance_qty, precision: 18, scale: 4, null: false, default: 0
      t.string :status, null: false, default: "match"
      t.references :counted_by, foreign_key: { to_table: :users }
      t.timestamps
    end

    create_table :stock_opnames do |t|
      t.string :opname_no, null: false
      t.references :warehouse, null: false, foreign_key: true
      t.date :start_date, null: false
      t.date :end_date
      t.string :freeze_scope, null: false
      t.string :status, null: false, default: "draft"
      t.decimal :variance_total, precision: 18, scale: 4
      t.references :created_by, null: false, foreign_key: { to_table: :users }
      t.references :approved_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :stock_opnames, :opname_no, unique: true

    create_table :stock_opname_items do |t|
      t.references :stock_opname, null: false, foreign_key: true
      t.references :inventory, null: false, foreign_key: true
      t.decimal :system_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :count_qty_1, precision: 18, scale: 4
      t.decimal :count_qty_2, precision: 18, scale: 4
      t.decimal :final_qty, precision: 18, scale: 4
      t.decimal :variance_qty, precision: 18, scale: 4
      t.string :status, null: false, default: "pending"
      t.timestamps
    end
  end

  def create_production_supply
    create_table :kitting_orders do |t|
      t.string :kitting_no, null: false
      t.string :request_no
      t.references :production_line, null: false, foreign_key: true
      t.date :schedule_date, null: false
      t.string :kitting_type, null: false
      t.string :status, null: false, default: "draft"
      t.references :requested_by, foreign_key: { to_table: :users }
      t.references :approved_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :kitting_orders, :kitting_no, unique: true

    create_table :kitting_order_items do |t|
      t.references :kitting_order, null: false, foreign_key: true
      t.references :part, null: false, foreign_key: true
      t.decimal :required_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :picked_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :shortage_qty, precision: 18, scale: 4, null: false, default: 0
      t.string :status, null: false, default: "open"
      t.timestamps
    end

    create_table :picking_lists do |t|
      t.string :picking_no, null: false
      t.references :kitting_order, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.datetime :picking_date
      t.string :status, null: false, default: "draft"
      t.references :created_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :picking_lists, :picking_no, unique: true

    create_table :picking_list_items do |t|
      t.references :picking_list, null: false, foreign_key: true
      t.references :part, null: false, foreign_key: true
      t.references :source_location, null: false, foreign_key: { to_table: :warehouse_locations }
      t.string :case_mark_no
      t.string :lot_no
      t.decimal :required_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :picked_qty, precision: 18, scale: 4, null: false, default: 0
      t.timestamps
    end

    create_table :issue_headers do |t|
      t.string :issue_no, null: false
      t.datetime :issue_date, null: false
      t.references :production_line, null: false, foreign_key: true
      t.string :issue_type, null: false
      t.string :reference_no
      t.string :status, null: false, default: "draft"
      t.references :issued_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :issue_headers, :issue_no, unique: true

    create_table :issue_items do |t|
      t.references :issue_header, null: false, foreign_key: true
      t.references :part, null: false, foreign_key: true
      t.references :source_location, null: false, foreign_key: { to_table: :warehouse_locations }
      t.string :case_mark_no
      t.string :lot_no
      t.decimal :qty, precision: 18, scale: 4, null: false, default: 0
      t.references :destination_line, null: false, foreign_key: { to_table: :production_lines }
      t.text :remarks
      t.timestamps
    end

    create_table :production_returns do |t|
      t.string :return_no, null: false
      t.datetime :return_date, null: false
      t.references :production_line, null: false, foreign_key: true
      t.string :status, null: false, default: "draft"
      t.references :returned_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :production_returns, :return_no, unique: true

    create_table :production_return_items do |t|
      t.references :production_return, null: false, foreign_key: true
      t.references :part, null: false, foreign_key: true
      t.string :case_mark_no
      t.string :lot_no
      t.decimal :qty, precision: 18, scale: 4, null: false, default: 0
      t.string :return_condition, null: false
      t.references :destination_location, foreign_key: { to_table: :warehouse_locations }
      t.timestamps
    end
  end

  def create_exception_tracking
    create_table :cripple_products do |t|
      t.string :record_no, null: false
      t.references :receipt_item, foreign_key: true
      t.references :production_return_item, foreign_key: true
      t.references :part, null: false, foreign_key: true
      t.string :case_mark_no
      t.decimal :qty, precision: 18, scale: 4, null: false, default: 0
      t.references :reason_code, null: false, foreign_key: true
      t.text :remarks
      t.datetime :recorded_at, null: false
      t.references :recorded_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :cripple_products, :record_no, unique: true

    create_table :shortages do |t|
      t.string :shortage_no, null: false
      t.string :source_type, null: false
      t.bigint :source_id, null: false
      t.references :part, null: false, foreign_key: true
      t.decimal :expected_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :actual_qty, precision: 18, scale: 4, null: false, default: 0
      t.decimal :shortage_qty, precision: 18, scale: 4, null: false, default: 0
      t.string :status, null: false, default: "open"
      t.timestamps
    end
    add_index :shortages, :shortage_no, unique: true

    create_table :part_trace_logs do |t|
      t.string :trace_no, null: false
      t.references :part, null: false, foreign_key: true
      t.string :case_mark_no
      t.string :lot_no
      t.string :source_module, null: false
      t.bigint :source_ref_id
      t.datetime :event_at, null: false
      t.text :remarks
      t.timestamps
    end
    add_index :part_trace_logs, :trace_no, unique: true
  end
end
