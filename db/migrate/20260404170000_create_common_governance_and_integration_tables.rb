class CreateCommonGovernanceAndIntegrationTables < ActiveRecord::Migration[8.1]
  def change
    create_common_governance_tables
    create_integration_tables
  end

  private

  def create_common_governance_tables
    create_table :approval_flows do |t|
      t.string :module_code, null: false
      t.string :document_type, null: false
      t.string :name, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end
    add_index :approval_flows, %i[module_code document_type], unique: true

    create_table :approval_steps do |t|
      t.references :approval_flow, null: false, foreign_key: true
      t.integer :step_no, null: false
      t.string :role_code, null: false
      t.string :action_type, null: false, default: "approve"
      t.boolean :required_flag, null: false, default: true
      t.boolean :active, null: false, default: true
      t.timestamps
    end
    add_index :approval_steps, %i[approval_flow_id step_no], unique: true

    create_table :approval_logs do |t|
      t.references :approval_flow, foreign_key: true
      t.string :document_type, null: false
      t.bigint :document_id, null: false
      t.integer :step_no
      t.string :action, null: false
      t.references :acted_by, foreign_key: { to_table: :users }
      t.datetime :acted_at, null: false
      t.text :remarks
      t.timestamps
    end
    add_index :approval_logs, %i[document_type document_id]

    create_table :audit_logs do |t|
      t.references :user, foreign_key: true
      t.string :auditable_type, null: false
      t.bigint :auditable_id, null: false
      t.string :action, null: false
      t.jsonb :old_values_json
      t.jsonb :new_values_json
      t.string :ip_address
      t.text :user_agent
      t.datetime :created_at, null: false
    end
    add_index :audit_logs, %i[auditable_type auditable_id]

    create_table :attachments do |t|
      t.string :uuid, limit: 36, null: false
      t.string :attachable_type, null: false
      t.bigint :attachable_id, null: false
      t.string :category, null: false
      t.string :file_name, null: false
      t.string :file_path, null: false
      t.bigint :file_size
      t.string :content_type
      t.references :uploaded_by, null: false, foreign_key: { to_table: :users }
      t.datetime :uploaded_at, null: false
      t.timestamps
    end
    add_index :attachments, :uuid, unique: true
    add_index :attachments, %i[attachable_type attachable_id]

    create_table :notifications do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.text :message, null: false
      t.string :notification_type, null: false, default: "info"
      t.string :reference_type
      t.bigint :reference_id
      t.datetime :read_at
      t.boolean :active, null: false, default: true
      t.timestamps
    end
    add_index :notifications, %i[reference_type reference_id]

    create_table :number_sequences do |t|
      t.string :module_code, null: false
      t.string :prefix, null: false
      t.string :plant_code
      t.string :period_type, null: false, default: "yearly"
      t.integer :current_value, null: false, default: 0
      t.string :reset_rule, null: false, default: "yearly"
      t.boolean :active, null: false, default: true
      t.timestamps
    end
    add_index :number_sequences, %i[module_code prefix plant_code], unique: true, name: "index_number_sequences_on_module_prefix_plant"
  end

  def create_integration_tables
    create_table :integration_endpoints do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.string :endpoint_type, null: false
      t.string :url, null: false
      t.string :method, null: false, default: "POST"
      t.boolean :active, null: false, default: true
      t.timestamps
    end
    add_index :integration_endpoints, :code, unique: true

    create_table :integration_jobs do |t|
      t.references :integration_endpoint, null: false, foreign_key: true
      t.string :integration_type, null: false
      t.string :source_module, null: false
      t.string :payload_ref
      t.jsonb :request_payload
      t.jsonb :response_payload
      t.string :status, null: false, default: "queued"
      t.integer :retry_count, null: false, default: 0
      t.datetime :next_retry_at
      t.timestamps
    end
    add_index :integration_jobs, %i[status next_retry_at]

    create_table :integration_logs do |t|
      t.references :integration_job, null: false, foreign_key: true
      t.string :log_type, null: false
      t.text :log_message
      t.datetime :logged_at, null: false
      t.timestamps
    end

    create_table :api_request_logs do |t|
      t.string :source_system, null: false
      t.string :endpoint, null: false
      t.string :request_method, null: false
      t.jsonb :request_payload
      t.integer :response_code
      t.jsonb :response_body
      t.datetime :requested_at, null: false
      t.timestamps
    end
    add_index :api_request_logs, %i[source_system requested_at]

    create_table :retry_queues do |t|
      t.string :source_module, null: false
      t.bigint :source_ref_id
      t.string :retry_type, null: false
      t.string :status, null: false, default: "pending"
      t.integer :retry_count, null: false, default: 0
      t.datetime :next_retry_at
      t.timestamps
    end

    create_table :hyvision_import_jobs do |t|
      t.string :batch_no, null: false
      t.string :status, null: false, default: "queued"
      t.datetime :requested_at, null: false
      t.datetime :processed_at
      t.integer :total_rows, null: false, default: 0
      t.integer :success_rows, null: false, default: 0
      t.integer :failed_rows, null: false, default: 0
      t.timestamps
    end
    add_index :hyvision_import_jobs, :batch_no, unique: true

    create_table :dms_orders do |t|
      t.string :external_order_no, null: false
      t.string :sales_order_no
      t.jsonb :payload_json
      t.string :status, null: false, default: "received"
      t.datetime :received_at, null: false
      t.timestamps
    end
    add_index :dms_orders, :external_order_no, unique: true

    create_table :sap_sync_jobs do |t|
      t.string :reference_type, null: false
      t.bigint :reference_id, null: false
      t.string :status, null: false, default: "queued"
      t.jsonb :request_payload
      t.jsonb :response_payload
      t.datetime :synced_at
      t.timestamps
    end
    add_index :sap_sync_jobs, %i[reference_type reference_id]

    create_table :tms_shipments do |t|
      t.string :shipment_no, null: false
      t.string :carrier_name
      t.jsonb :payload_json
      t.string :status, null: false, default: "received"
      t.datetime :received_at, null: false
      t.timestamps
    end
    add_index :tms_shipments, :shipment_no, unique: true

    create_table :fssc_status_jobs do |t|
      t.references :carrier_invoice_header, null: false, foreign_key: true
      t.string :status, null: false, default: "queued"
      t.jsonb :request_payload
      t.jsonb :response_payload
      t.datetime :processed_at
      t.timestamps
    end

    create_table :rfid_reader_events do |t|
      t.string :reader_code, null: false
      t.string :epc_code, null: false
      t.datetime :read_at, null: false
      t.string :area_code
      t.string :zone_code
      t.jsonb :raw_payload
      t.timestamps
    end
    add_index :rfid_reader_events, %i[epc_code read_at]

    create_table :rfid_handheld_events do |t|
      t.string :device_code, null: false
      t.string :epc_code, null: false
      t.datetime :scanned_at, null: false
      t.references :operator, foreign_key: { to_table: :users }
      t.jsonb :raw_payload
      t.timestamps
    end
    add_index :rfid_handheld_events, %i[epc_code scanned_at]

    create_table :rfid_tag_lifecycle_logs do |t|
      t.references :rfid_tag, null: false, foreign_key: true
      t.string :action_type, null: false
      t.datetime :action_at, null: false
      t.references :action_by, foreign_key: { to_table: :users }
      t.text :note
      t.timestamps
    end
  end
end
