class AddCompanyProfileFieldsToTenantSettings < ActiveRecord::Migration[8.1]
  def change
    unless table_exists?(:tenant_settings)
      create_table :tenant_settings do |t|
        t.references :tenant, null: false, foreign_key: true
        t.jsonb :numbering_json
        t.text :receipt_footer
        t.jsonb :whatsapp_templates_json
        t.string :company_name
        t.text :company_address
        t.string :company_phone
        t.string :company_email
        t.string :company_website
        t.string :company_logo
        t.string :company_tax_id

        t.timestamps
      end
    else
      add_column :tenant_settings, :company_name, :string unless column_exists?(:tenant_settings, :company_name)
      add_column :tenant_settings, :company_address, :text unless column_exists?(:tenant_settings, :company_address)
      add_column :tenant_settings, :company_phone, :string unless column_exists?(:tenant_settings, :company_phone)
      add_column :tenant_settings, :company_email, :string unless column_exists?(:tenant_settings, :company_email)
      add_column :tenant_settings, :company_website, :string unless column_exists?(:tenant_settings, :company_website)
      add_column :tenant_settings, :company_logo, :string unless column_exists?(:tenant_settings, :company_logo)
      add_column :tenant_settings, :company_tax_id, :string unless column_exists?(:tenant_settings, :company_tax_id)
      add_column :tenant_settings, :numbering_json, :jsonb unless column_exists?(:tenant_settings, :numbering_json)
      add_column :tenant_settings, :receipt_footer, :text unless column_exists?(:tenant_settings, :receipt_footer)
      add_column :tenant_settings, :whatsapp_templates_json, :jsonb unless column_exists?(:tenant_settings, :whatsapp_templates_json)
    end
  end
end
