class ConvertTenantSettingsJsonToJsonb < ActiveRecord::Migration[8.1]
  def up
    return unless postgresql?
    return unless table_exists?(:tenant_settings)

    convert_column(:numbering_json)
    convert_column(:whatsapp_templates_json)
  end

  def down
    return unless postgresql?
    return unless table_exists?(:tenant_settings)

    revert_column(:numbering_json)
    revert_column(:whatsapp_templates_json)
  end

  private

  def convert_column(column_name)
    return unless column_exists?(:tenant_settings, column_name)
    return if column_type(column_name) == :jsonb

    change_column :tenant_settings,
                  column_name,
                  :jsonb,
                  using: "#{column_name}::jsonb"
  end

  def revert_column(column_name)
    return unless column_exists?(:tenant_settings, column_name)
    return if column_type(column_name) == :text

    change_column :tenant_settings,
                  column_name,
                  :text,
                  using: "#{column_name}::text"
  end

  def column_type(column_name)
    connection.columns(:tenant_settings).find { |column| column.name == column_name.to_s }&.type
  end

  def postgresql?
    connection.adapter_name.casecmp("PostgreSQL").zero?
  end
end
