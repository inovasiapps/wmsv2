class DropLegacyTables < ActiveRecord::Migration[8.1]
  LEGACY_TABLES = %i[
    addons
    asset_categories
    asset_locations
    asset_tags
    assets
    audit_logs
    checklist_template_items
    checklist_templates
    customers
    departments
    document_attachments
    downtime_logs
    inspection_log_items
    inspection_logs
    maintenance_histories
    maintenance_requests
    menu_items
    notifications
    outlets
    pm_schedules
    productivity_calendar_events
    request_categories
    request_subcategories
    service_prices
    services
    sparepart_stock_movements
    sparepart_stocks
    spareparts
    stock_movement_document_items
    stock_movement_documents
    vendors
    work_order_checklists
    work_order_spareparts
    work_orders
  ].freeze

  def up
    remove_reference :users, :outlet, foreign_key: true if column_exists?(:users, :outlet_id)

    with_disabled_foreign_key_checks do
      LEGACY_TABLES.each do |table_name|
        drop_table table_name, if_exists: true
      end
    end
  end

  def down
    raise ActiveRecord::IrreversibleMigration, "Legacy tables were intentionally removed."
  end

  private

  def with_disabled_foreign_key_checks
    if mysql_like?
      connection.execute("SET FOREIGN_KEY_CHECKS = 0")
    end

    yield
  ensure
    if mysql_like?
      connection.execute("SET FOREIGN_KEY_CHECKS = 1")
    end
  end

  def mysql_like?
    connection.adapter_name.match?(/mysql/i)
  end
end
