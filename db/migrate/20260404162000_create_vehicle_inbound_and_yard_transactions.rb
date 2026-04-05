class CreateVehicleInboundAndYardTransactions < ActiveRecord::Migration[8.1]
  def change
    create_vehicles
    create_vehicle_imports
    create_vehicle_flow
    create_vehicle_inspection_and_repair
    create_yard_stock_and_maintenance
  end

  private

  def create_vehicles
    create_table :vehicles do |t|
      t.string :uuid, limit: 36, null: false
      t.string :vin, null: false
      t.string :engine_no
      t.references :vehicle_model, null: false, foreign_key: true
      t.references :vehicle_variant, null: false, foreign_key: true
      t.references :vehicle_color, null: false, foreign_key: true
      t.date :production_date
      t.references :source_line, foreign_key: { to_table: :production_lines }
      t.references :current_status, null: false, foreign_key: { to_table: :vehicle_statuses }
      t.references :current_yard_slot, foreign_key: { to_table: :yard_slots }
      t.boolean :hold_flag, null: false, default: false
      t.string :washing_status
      t.string :pdi_status
      t.string :outbound_status
      t.boolean :active, null: false, default: true
      t.timestamps
    end
    add_index :vehicles, :uuid, unique: true
    add_index :vehicles, :vin, unique: true
  end

  def create_vehicle_imports
    create_table :vehicle_imports do |t|
      t.string :batch_no, null: false
      t.string :source_system, null: false
      t.datetime :import_date, null: false
      t.integer :total_rows, null: false, default: 0
      t.integer :success_rows, null: false, default: 0
      t.integer :failed_rows, null: false, default: 0
      t.string :status, null: false, default: "processing"
      t.references :imported_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :vehicle_imports, :batch_no, unique: true
  end

  def create_vehicle_flow
    create_table :vehicle_handovers do |t|
      t.string :handover_no, null: false
      t.references :vehicle, null: false, foreign_key: true
      t.datetime :handover_date, null: false
      t.references :source_line, foreign_key: { to_table: :production_lines }
      t.references :target_yard_area, foreign_key: { to_table: :yard_areas }
      t.references :received_by, foreign_key: { to_table: :users }
      t.string :status, null: false, default: "created"
      t.text :remarks
      t.timestamps
    end
    add_index :vehicle_handovers, :handover_no, unique: true

    create_table :vin_rfid_bindings do |t|
      t.references :vehicle, null: false, foreign_key: true
      t.references :rfid_tag, null: false, foreign_key: true
      t.datetime :bind_date, null: false
      t.references :bind_by, foreign_key: { to_table: :users }
      t.boolean :active_flag, null: false, default: true
      t.timestamps
    end
    add_index :vin_rfid_bindings, %i[vehicle_id active_flag]
    add_index :vin_rfid_bindings, %i[rfid_tag_id active_flag]

    create_table :vehicle_inbounds do |t|
      t.string :inbound_no, null: false
      t.references :vehicle, null: false, foreign_key: true
      t.datetime :inbound_date, null: false
      t.string :inbound_source, null: false
      t.references :target_yard_area, null: false, foreign_key: { to_table: :yard_areas }
      t.string :status, null: false, default: "draft"
      t.references :verified_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :vehicle_inbounds, :inbound_no, unique: true

    create_table :vehicle_positionings do |t|
      t.string :positioning_no, null: false
      t.references :vehicle, null: false, foreign_key: true
      t.references :yard_slot, null: false, foreign_key: true
      t.datetime :positioned_at, null: false
      t.references :positioned_by, foreign_key: { to_table: :users }
      t.text :remarks
      t.timestamps
    end
    add_index :vehicle_positionings, :positioning_no, unique: true

    create_table :vehicle_movements do |t|
      t.string :movement_no, null: false
      t.references :vehicle, null: false, foreign_key: true
      t.references :source_slot, foreign_key: { to_table: :yard_slots }
      t.references :destination_slot, null: false, foreign_key: { to_table: :yard_slots }
      t.string :movement_reason, null: false
      t.datetime :moved_at, null: false
      t.references :moved_by, foreign_key: { to_table: :users }
      t.text :remarks
      t.timestamps
    end
    add_index :vehicle_movements, :movement_no, unique: true
    add_index :vehicle_movements, %i[vehicle_id moved_at]

    create_table :vehicle_status_logs do |t|
      t.references :vehicle, null: false, foreign_key: true
      t.references :old_status, foreign_key: { to_table: :vehicle_statuses }
      t.references :new_status, null: false, foreign_key: { to_table: :vehicle_statuses }
      t.datetime :changed_at, null: false
      t.references :changed_by, foreign_key: { to_table: :users }
      t.string :source_type
      t.bigint :source_ref_id
      t.text :remarks
      t.timestamps
    end

    create_table :vehicle_hold_logs do |t|
      t.references :vehicle, null: false, foreign_key: true
      t.references :hold_reason, null: false, foreign_key: true
      t.string :hold_status, null: false
      t.datetime :hold_at
      t.references :hold_by, foreign_key: { to_table: :users }
      t.datetime :released_at
      t.references :released_by, foreign_key: { to_table: :users }
      t.text :remarks
      t.timestamps
    end
  end

  def create_vehicle_inspection_and_repair
    create_table :vehicle_pdis do |t|
      t.string :pdi_no, null: false
      t.references :vehicle, null: false, foreign_key: true
      t.references :inspection_template, null: false, foreign_key: true
      t.string :result, null: false
      t.string :washing_status
      t.datetime :checked_at, null: false
      t.references :checked_by, foreign_key: { to_table: :users }
      t.text :remarks
      t.timestamps
    end
    add_index :vehicle_pdis, :pdi_no, unique: true

    create_table :vehicle_pdi_items do |t|
      t.references :vehicle_pdi, null: false, foreign_key: true
      t.references :inspection_template_item, null: false, foreign_key: true
      t.string :result_value, null: false
      t.text :notes
      t.timestamps
    end

    create_table :vehicle_damages do |t|
      t.string :damage_no, null: false
      t.references :vehicle, null: false, foreign_key: true
      t.references :damage_type, null: false, foreign_key: true
      t.string :location_on_vehicle, null: false
      t.string :severity, null: false
      t.integer :photo_count, null: false, default: 0
      t.string :status, null: false, default: "open"
      t.datetime :reported_at, null: false
      t.references :reported_by, foreign_key: { to_table: :users }
      t.text :remarks
      t.timestamps
    end
    add_index :vehicle_damages, :damage_no, unique: true

    create_table :repair_requests do |t|
      t.string :repair_no, null: false
      t.references :vehicle_damage, null: false, foreign_key: true
      t.references :vehicle, null: false, foreign_key: true
      t.datetime :request_date, null: false
      t.string :repair_status, null: false, default: "open"
      t.references :requested_by, foreign_key: { to_table: :users }
      t.datetime :completed_at
      t.timestamps
    end
    add_index :repair_requests, :repair_no, unique: true

    create_table :repair_actions do |t|
      t.references :repair_request, null: false, foreign_key: true
      t.datetime :action_date, null: false
      t.text :action_notes
      t.references :performed_by, foreign_key: { to_table: :users }
      t.string :status, null: false, default: "in_progress"
      t.timestamps
    end
  end

  def create_yard_stock_and_maintenance
    create_table :yard_stock_takes do |t|
      t.string :stock_take_no, null: false
      t.references :yard_area, null: false, foreign_key: true
      t.date :stock_take_date, null: false
      t.string :method, null: false
      t.string :status, null: false, default: "draft"
      t.references :created_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :yard_stock_takes, :stock_take_no, unique: true

    create_table :yard_stock_take_items do |t|
      t.references :yard_stock_take, null: false, foreign_key: true
      t.references :vehicle, foreign_key: true
      t.references :expected_slot, foreign_key: { to_table: :yard_slots }
      t.references :found_slot, foreign_key: { to_table: :yard_slots }
      t.boolean :found_flag, null: false, default: false
      t.boolean :variance_flag, null: false, default: false
      t.text :notes
      t.timestamps
    end

    create_table :vehicle_maintenance_logs do |t|
      t.references :vehicle, null: false, foreign_key: true
      t.string :maintenance_type, null: false
      t.date :scheduled_date
      t.date :performed_date
      t.string :status, null: false, default: "scheduled"
      t.text :notes
      t.references :performed_by, foreign_key: { to_table: :users }
      t.timestamps
    end
  end
end
