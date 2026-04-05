class AlignSchemaFieldsWithFullSpecStageTwo < ActiveRecord::Migration[8.1]
  class MigrationRecord < ActiveRecord::Base
    self.abstract_class = true
  end

  TABLE_MODELS = {
    "warehouses" => Class.new(MigrationRecord),
    "warehouse_zones" => Class.new(MigrationRecord),
    "warehouse_locations" => Class.new(MigrationRecord),
    "parts" => Class.new(MigrationRecord),
    "vehicle_models" => Class.new(MigrationRecord),
    "vehicle_variants" => Class.new(MigrationRecord),
    "inspection_template_items" => Class.new(MigrationRecord),
    "damage_types" => Class.new(MigrationRecord),
    "dealers" => Class.new(MigrationRecord),
    "vehicle_status_logs" => Class.new(MigrationRecord),
    "vehicle_pdi_items" => Class.new(MigrationRecord),
    "vehicles" => Class.new(MigrationRecord),
    "integration_jobs" => Class.new(MigrationRecord)
  }.freeze

  TABLE_MODELS.each do |table_name, klass|
    klass.table_name = table_name
    klass.inheritance_column = :_type_disabled
  end

  def up
    add_alias_columns
    backfill_alias_columns
  end

  def down
    raise ActiveRecord::IrreversibleMigration, "Stage two alignment is additive and should not be rolled back automatically."
  end

  private

  def add_alias_columns
    add_column :warehouses, :is_internal, :boolean unless column_exists?(:warehouses, :is_internal)
    add_column :warehouses, :is_external, :boolean unless column_exists?(:warehouses, :is_external)

    add_column :warehouse_zones, :area_id, :bigint unless column_exists?(:warehouse_zones, :area_id)
    add_column :warehouse_locations, :area_id, :bigint unless column_exists?(:warehouse_locations, :area_id)
    add_column :warehouse_locations, :zone_id, :bigint unless column_exists?(:warehouse_locations, :zone_id)

    add_column :parts, :category_id, :bigint unless column_exists?(:parts, :category_id)

    add_column :vehicle_models, :code, :string unless column_exists?(:vehicle_models, :code)
    add_column :vehicle_models, :brand, :string unless column_exists?(:vehicle_models, :brand)

    add_column :vehicle_variants, :model_id, :bigint unless column_exists?(:vehicle_variants, :model_id)
    add_column :vehicle_variants, :code, :string unless column_exists?(:vehicle_variants, :code)
    add_column :vehicle_variants, :name, :string unless column_exists?(:vehicle_variants, :name)
    add_column :vehicle_variants, :engine_type, :string unless column_exists?(:vehicle_variants, :engine_type)
    add_column :vehicle_variants, :transmission, :string unless column_exists?(:vehicle_variants, :transmission)
    add_column :vehicle_variants, :fuel_type, :string unless column_exists?(:vehicle_variants, :fuel_type)

    add_column :inspection_template_items, :item_no, :integer unless column_exists?(:inspection_template_items, :item_no)
    add_column :inspection_template_items, :mandatory_flag, :boolean, null: false, default: false unless column_exists?(:inspection_template_items, :mandatory_flag)

    add_column :damage_types, :severity_default, :string unless column_exists?(:damage_types, :severity_default)

    add_column :dealers, :code, :string unless column_exists?(:dealers, :code)
    add_column :dealers, :name, :string unless column_exists?(:dealers, :name)

    add_column :vehicle_status_logs, :from_status_id, :bigint unless column_exists?(:vehicle_status_logs, :from_status_id)
    add_column :vehicle_status_logs, :to_status_id, :bigint unless column_exists?(:vehicle_status_logs, :to_status_id)

    add_column :vehicle_pdi_items, :note, :text unless column_exists?(:vehicle_pdi_items, :note)

    add_column :vehicles, :model_id, :bigint unless column_exists?(:vehicles, :model_id)
    add_column :vehicles, :variant_id, :bigint unless column_exists?(:vehicles, :variant_id)
    add_column :vehicles, :color_id, :bigint unless column_exists?(:vehicles, :color_id)

    add_column :integration_jobs, :endpoint_id, :bigint unless column_exists?(:integration_jobs, :endpoint_id)
  end

  def backfill_alias_columns
    backfill("warehouses") do |row|
      row.is_internal = row.warehouse_type == "internal"
      row.is_external = row.warehouse_type == "external"
    end

    backfill("warehouse_zones") do |row|
      row.area_id = row.warehouse_area_id
    end

    backfill("warehouse_locations") do |row|
      row.area_id = row.warehouse_area_id
      row.zone_id = row.warehouse_zone_id
    end

    backfill("parts") do |row|
      row.category_id = row.part_category_id
    end

    backfill("vehicle_models") do |row|
      row.code = row.model_code
      row.brand = row.brand_name
    end

    backfill("vehicle_variants") do |row|
      row.model_id = row.vehicle_model_id
      row.code = row.variant_code
      row.name = row.variant_name
    end

    backfill("inspection_template_items") do |row|
      row.item_no = row.line_no
      row.mandatory_flag = row.required_flag
    end

    backfill("damage_types") do |row|
      row.severity_default = row.severity_level
    end

    backfill("dealers") do |row|
      row.code = row.dealer_code
      row.name = row.dealer_name
    end

    backfill("vehicle_status_logs") do |row|
      row.from_status_id = row.old_status_id
      row.to_status_id = row.new_status_id
    end

    backfill("vehicle_pdi_items") do |row|
      row.note = row.notes
    end

    backfill("vehicles") do |row|
      row.model_id = row.vehicle_model_id
      row.variant_id = row.vehicle_variant_id
      row.color_id = row.vehicle_color_id
    end

    backfill("integration_jobs") do |row|
      row.endpoint_id = row.integration_endpoint_id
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
