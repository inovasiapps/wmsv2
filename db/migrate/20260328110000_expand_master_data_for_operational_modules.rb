class ExpandMasterDataForOperationalModules < ActiveRecord::Migration[8.1]
  def change
    enhance_existing_master_tables
    create_reference_master_tables
  end

  private

  def enhance_existing_master_tables
    add_column :warehouses, :operator_name, :string, limit: 120 unless column_exists?(:warehouses, :operator_name)

    add_column :storage_locations, :barcode_value, :string, limit: 80 unless column_exists?(:storage_locations, :barcode_value)
    add_column :storage_locations, :capacity_qty, :decimal, precision: 18, scale: 2, default: 0, null: false unless column_exists?(:storage_locations, :capacity_qty)

    add_column :yards, :yard_type, :string, limit: 30, default: "vehicle", null: false unless column_exists?(:yards, :yard_type)

    add_column :yard_zones, :zone_type, :string, limit: 30, default: "general", null: false unless column_exists?(:yard_zones, :zone_type)

    add_column :yard_slots, :capacity_unit, :integer, default: 1, null: false unless column_exists?(:yard_slots, :capacity_unit)
    add_column :yard_slots, :occupancy_status, :string, limit: 20, default: "empty", null: false unless column_exists?(:yard_slots, :occupancy_status)

    add_column :yard_rules, :storage_constraint, :string, limit: 100 unless column_exists?(:yard_rules, :storage_constraint)
    add_column :yard_rules, :status, :string, limit: 20, default: "active", null: false unless column_exists?(:yard_rules, :status)

    unless column_exists?(:yard_rules, :target_yard_zone_id)
      add_reference :yard_rules, :target_yard_zone, foreign_key: { to_table: :yard_zones }
    end
  end

  def create_reference_master_tables
    create_dealers
    create_carriers
    create_vehicle_models
    create_vehicle_variants
  end

  def create_dealers
    return if table_exists?(:dealers)

    create_table :dealers do |t|
      t.references :tenant, null: false, foreign_key: true
      t.string :dealer_code, null: false, limit: 40
      t.string :dealer_name, null: false, limit: 120
      t.string :status, null: false, limit: 20, default: "active"
      t.string :phone, limit: 50
      t.string :email, limit: 120
      t.text :address
      t.timestamps
    end

    add_index :dealers, [:tenant_id, :dealer_code], unique: true
  end

  def create_carriers
    return if table_exists?(:carriers)

    create_table :carriers do |t|
      t.references :tenant, null: false, foreign_key: true
      t.string :carrier_code, null: false, limit: 40
      t.string :carrier_name, null: false, limit: 120
      t.string :carrier_type, null: false, limit: 30, default: "car_carrier"
      t.string :status, null: false, limit: 20, default: "active"
      t.string :phone, limit: 50
      t.string :email, limit: 120
      t.text :address
      t.timestamps
    end

    add_index :carriers, [:tenant_id, :carrier_code], unique: true
  end

  def create_vehicle_models
    return if table_exists?(:vehicle_models)

    create_table :vehicle_models do |t|
      t.references :tenant, null: false, foreign_key: true
      t.string :model_code, null: false, limit: 50
      t.string :model_name, null: false, limit: 120
      t.string :brand_name, limit: 80
      t.string :status, null: false, limit: 20, default: "active"
      t.timestamps
    end

    add_index :vehicle_models, [:tenant_id, :model_code], unique: true
  end

  def create_vehicle_variants
    return if table_exists?(:vehicle_variants)

    create_table :vehicle_variants do |t|
      t.references :tenant, null: false, foreign_key: true
      t.references :vehicle_model, null: false, foreign_key: true
      t.string :variant_code, null: false, limit: 50
      t.string :variant_name, null: false, limit: 120
      t.string :color_code, limit: 50
      t.string :status, null: false, limit: 20, default: "active"
      t.timestamps
    end

    add_index :vehicle_variants, [:vehicle_model_id, :variant_code], unique: true
  end
end
