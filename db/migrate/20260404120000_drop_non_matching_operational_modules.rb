class DropNonMatchingOperationalModules < ActiveRecord::Migration[8.1]
  TABLES_TO_DROP = %i[
    attachments
    audit_logs
    bastk_documents
    billing_records
    carrier_invoice_items
    carrier_invoices
    case_items
    dealer_pos
    delivery_orders
    exception_records
    import_jobs
    integration_endpoint_configs
    integration_logs
    integration_retry_logs
    invoice_status_logs
    kd_shipments
    kd_storage_events
    maintenance_records
    ng_products
    oem_invoices
    outbound_order_items
    outbound_orders
    outbound_requests
    packing_list_items
    packing_lists
    part_cases
    part_movements
    part_packagings
    partners
    parts
    payment_status_updates
    pdi_records
    periodic_sync_jobs
    production_buffer_handoffs
    production_consumptions
    quality_tests
    reconciliation_reports
    reinspections
    rfid_readers
    sales_orders
    scan_events
    shipping_gi_records
    ships
    stock_opname_items
    stock_opnames
    supplier_deliveries
    supplier_delivery_updates
    supplier_user_scopes
    temporary_vdc_allocations
    vdc_capacity_snapshots
    vehicle_handovers
    vehicle_movements
    vehicle_status_histories
    vehicle_units
    vin_sap_sync_logs
    washing_records
  ].freeze

  def up
    TABLES_TO_DROP.each do |table_name|
      execute("DROP TABLE IF EXISTS #{quote_table_name(table_name)} CASCADE")
    end
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
