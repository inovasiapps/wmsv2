class CreateMasterDataFoundation < ActiveRecord::Migration[8.1]
  def change
    create_warehouses
    create_storage_locations
    create_yards
    create_yard_zones
    create_yard_slots
    create_yard_rules
    create_rfid_tags
  end

  private

  def create_warehouses
    return if table_exists?(:warehouses)

    create_table :warehouses do |t|
      t.references :tenant, null: false, foreign_key: true
      t.string :code, null: false, limit: 40
      t.string :name, null: false, limit: 120
      t.string :warehouse_type, null: false, limit: 30, default: "internal"
      t.string :status, null: false, limit: 20, default: "active"
      t.text :address
      t.timestamps
    end

    add_index :warehouses, [:tenant_id, :code], unique: true
  end

  def create_storage_locations
    return if table_exists?(:storage_locations)

    create_table :storage_locations do |t|
      t.references :tenant, null: false, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.string :code, null: false, limit: 50
      t.string :name, null: false, limit: 120
      t.string :location_type, null: false, limit: 30, default: "rack"
      t.string :status, null: false, limit: 20, default: "active"
      t.timestamps
    end

    add_index :storage_locations, [:warehouse_id, :code], unique: true
  end

  def create_yards
    return if table_exists?(:yards)

    create_table :yards do |t|
      t.references :tenant, null: false, foreign_key: true
      t.references :warehouse, foreign_key: true
      t.string :code, null: false, limit: 40
      t.string :name, null: false, limit: 120
      t.string :status, null: false, limit: 20, default: "active"
      t.timestamps
    end

    add_index :yards, [:tenant_id, :code], unique: true
  end

  def create_yard_zones
    return if table_exists?(:yard_zones)

    create_table :yard_zones do |t|
      t.references :yard, null: false, foreign_key: true
      t.string :code, null: false, limit: 40
      t.string :name, null: false, limit: 120
      t.integer :capacity, null: false, default: 0
      t.string :status, null: false, limit: 20, default: "active"
      t.timestamps
    end

    add_index :yard_zones, [:yard_id, :code], unique: true
  end

  def create_yard_slots
    return if table_exists?(:yard_slots)

    create_table :yard_slots do |t|
      t.references :yard_zone, null: false, foreign_key: true
      t.string :code, null: false, limit: 40
      t.string :row_no, limit: 30
      t.string :slot_no, limit: 30
      t.string :status, null: false, limit: 20, default: "available"
      t.timestamps
    end

    add_index :yard_slots, [:yard_zone_id, :code], unique: true
  end

  def create_yard_rules
    return if table_exists?(:yard_rules)

    create_table :yard_rules do |t|
      t.references :tenant, null: false, foreign_key: true
      t.references :yard, null: false, foreign_key: true
      t.string :code, null: false, limit: 40
      t.string :vehicle_model_code, limit: 50
      t.string :vehicle_variant_code, limit: 50
      t.integer :priority, null: false, default: 0
      t.boolean :active, null: false, default: true
      t.timestamps
    end

    add_index :yard_rules, [:yard_id, :code], unique: true
  end

  def create_rfid_tags
    return if table_exists?(:rfid_tags)

    create_table :rfid_tags do |t|
      t.references :tenant, null: false, foreign_key: true
      t.string :epc_code, null: false, limit: 80
      t.string :status, null: false, limit: 20, default: "available"
      t.datetime :bound_at
      t.timestamps
    end

    add_index :rfid_tags, [:tenant_id, :epc_code], unique: true
  end
end
