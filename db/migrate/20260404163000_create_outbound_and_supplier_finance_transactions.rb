class CreateOutboundAndSupplierFinanceTransactions < ActiveRecord::Migration[8.1]
  def change
    create_outbound
    create_supplier_delivery
    create_carrier_invoices
  end

  private

  def create_outbound
    create_table :outbound_requests do |t|
      t.string :request_no, null: false
      t.string :source_system, null: false
      t.string :outbound_type, null: false
      t.string :sales_order_no
      t.datetime :request_date, null: false
      t.references :dealer, foreign_key: true
      t.string :status, null: false, default: "new"
      t.jsonb :raw_payload_json
      t.timestamps
    end
    add_index :outbound_requests, :request_no, unique: true

    create_table :outbound_orders do |t|
      t.string :outbound_no, null: false
      t.string :outbound_type, null: false
      t.string :request_source, null: false
      t.references :outbound_request, foreign_key: true
      t.references :dealer, foreign_key: true
      t.references :carrier, foreign_key: { to_table: :car_carriers }
      t.references :destination, foreign_key: true
      t.date :outbound_date
      t.string :status, null: false, default: "draft"
      t.string :sales_order_no
      t.string :delivery_order_no
      t.references :created_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :outbound_orders, :outbound_no, unique: true

    create_table :outbound_order_items do |t|
      t.references :outbound_order, null: false, foreign_key: true
      t.references :vehicle, null: false, foreign_key: true
      t.string :vin, null: false
      t.integer :sequence_no
      t.string :pick_status, null: false, default: "pending"
      t.string :load_status, null: false, default: "pending"
      t.string :outbound_status, null: false, default: "pending"
      t.timestamps
    end

    create_table :delivery_orders do |t|
      t.string :delivery_order_no, null: false
      t.references :outbound_order, null: false, foreign_key: true
      t.date :issue_date, null: false
      t.datetime :printed_at
      t.references :printed_by, foreign_key: { to_table: :users }
      t.string :status, null: false, default: "draft"
      t.timestamps
    end
    add_index :delivery_orders, :delivery_order_no, unique: true

    create_table :actual_outbounds do |t|
      t.string :actual_outbound_no, null: false
      t.references :outbound_order, null: false, foreign_key: true
      t.datetime :actual_outbound_date, null: false
      t.references :carrier, foreign_key: { to_table: :car_carriers }
      t.string :gate_no
      t.references :confirmed_by, foreign_key: { to_table: :users }
      t.text :remarks
      t.timestamps
    end
    add_index :actual_outbounds, :actual_outbound_no, unique: true

    create_table :gate_outs do |t|
      t.string :gate_out_no, null: false
      t.references :vehicle, null: false, foreign_key: true
      t.references :outbound_order, foreign_key: true
      t.references :actual_outbound, foreign_key: true
      t.datetime :gate_out_time, null: false
      t.string :gate_no
      t.references :verified_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :gate_outs, :gate_out_no, unique: true
    add_index :gate_outs, %i[vehicle_id gate_out_time]

    create_table :bastk_batches do |t|
      t.string :bastk_batch_no, null: false
      t.references :outbound_order, null: false, foreign_key: true
      t.integer :print_count, null: false, default: 0
      t.datetime :printed_at
      t.references :printed_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :bastk_batches, :bastk_batch_no, unique: true

    create_table :bastk_items do |t|
      t.references :bastk_batch, null: false, foreign_key: true
      t.references :vehicle, null: false, foreign_key: true
      t.string :vin, null: false
      t.boolean :signed_flag, null: false, default: false
      t.timestamps
    end
  end

  def create_supplier_delivery
    create_table :supplier_delivery_updates do |t|
      t.string :delivery_update_no, null: false
      t.references :carrier, null: false, foreign_key: { to_table: :car_carriers }
      t.references :delivery_order, foreign_key: true
      t.references :outbound_order, foreign_key: true
      t.date :pickup_date
      t.date :receiving_date
      t.string :status, null: false, default: "on_delivery"
      t.boolean :final_submitted_flag, null: false, default: false
      t.references :updated_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :supplier_delivery_updates, :delivery_update_no, unique: true
    add_index :supplier_delivery_updates, :delivery_update_no, name: "index_supplier_delivery_updates_on_delivery_no"

    create_table :supplier_delivery_photos do |t|
      t.references :supplier_delivery_update, null: false, foreign_key: true
      t.string :photo_type, null: false
      t.bigint :attachment_id
      t.timestamps
    end

    create_table :carrier_confirmations do |t|
      t.references :outbound_order, null: false, foreign_key: true
      t.references :carrier, null: false, foreign_key: { to_table: :car_carriers }
      t.string :confirm_status, null: false, default: "pending"
      t.datetime :confirmed_at
      t.text :note
      t.timestamps
    end
  end

  def create_carrier_invoices
    create_table :carrier_invoice_headers do |t|
      t.string :invoice_no, null: false
      t.references :carrier, null: false, foreign_key: { to_table: :car_carriers }
      t.date :invoice_date, null: false
      t.decimal :tax_base_amount, precision: 18, scale: 2, null: false, default: 0
      t.decimal :vat_amount, precision: 18, scale: 2, null: false, default: 0
      t.decimal :withholding_amount, precision: 18, scale: 2, null: false, default: 0
      t.decimal :total_amount, precision: 18, scale: 2, null: false, default: 0
      t.string :payment_status, null: false, default: "submitted"
      t.string :fssc_no
      t.string :status, null: false, default: "draft"
      t.references :submitted_by, foreign_key: { to_table: :users }
      t.timestamps
    end
    add_index :carrier_invoice_headers, :invoice_no, unique: true

    create_table :carrier_invoice_items do |t|
      t.references :carrier_invoice_header, null: false, foreign_key: true
      t.references :vehicle, null: false, foreign_key: true
      t.references :outbound_order, foreign_key: true
      t.string :vin, null: false
      t.references :dealer, foreign_key: true
      t.decimal :shipping_fee, precision: 18, scale: 2, null: false, default: 0
      t.text :remarks
      t.timestamps
    end

    create_table :invoice_approval_logs do |t|
      t.references :carrier_invoice_header, null: false, foreign_key: true
      t.string :old_status
      t.string :new_status, null: false
      t.references :changed_by, foreign_key: { to_table: :users }
      t.datetime :changed_at, null: false
      t.text :notes
      t.timestamps
    end

    create_table :oem_invoice_status_logs do |t|
      t.references :carrier_invoice_header, null: false, foreign_key: true
      t.string :status, null: false
      t.string :fssc_no
      t.datetime :changed_at, null: false
      t.references :changed_by, foreign_key: { to_table: :users }
      t.timestamps
    end

    create_table :fssc_status_syncs do |t|
      t.references :carrier_invoice_header, null: false, foreign_key: true
      t.jsonb :request_payload
      t.jsonb :response_payload
      t.string :sync_status, null: false, default: "queued"
      t.datetime :synced_at
      t.timestamps
    end
  end
end
