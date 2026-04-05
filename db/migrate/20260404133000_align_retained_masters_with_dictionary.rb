class AlignRetainedMastersWithDictionary < ActiveRecord::Migration[8.1]
  def change
    align_users
    align_roles
    align_user_roles
    align_warehouses
    align_storage_locations
    align_yards
    align_yard_zones
    align_yard_slots
    align_vehicle_models
    align_vehicle_variants
    align_dealers
    align_carriers
    align_rfid_tags
  end

  private

  def align_users
    rename_column :users, :status, :legacy_status if column_exists?(:users, :status)
    rename_column :users, :user_status, :status if column_exists?(:users, :user_status)

    add_column :users, :uuid, :string, limit: 36 unless column_exists?(:users, :uuid)
    add_column :users, :company_id, :bigint unless column_exists?(:users, :company_id)
    add_column :users, :plant_id, :bigint unless column_exists?(:users, :plant_id)
    add_column :users, :phone, :string unless column_exists?(:users, :phone)
    add_column :users, :user_type, :string, limit: 30 unless column_exists?(:users, :user_type)
    add_column :users, :employee_no, :string unless column_exists?(:users, :employee_no)
    add_column :users, :active, :boolean, null: false, default: true unless column_exists?(:users, :active)

    add_index :users, :uuid, unique: true unless index_exists?(:users, :uuid)
  end

  def align_roles
    add_column :roles, :active, :boolean, null: false, default: true unless column_exists?(:roles, :active)
  end

  def align_user_roles
    add_column :user_roles, :plant_id, :bigint unless column_exists?(:user_roles, :plant_id)
    add_column :user_roles, :warehouse_id, :bigint unless column_exists?(:user_roles, :warehouse_id)
    add_column :user_roles, :yard_area_id, :bigint unless column_exists?(:user_roles, :yard_area_id)
    add_column :user_roles, :active, :boolean, null: false, default: true unless column_exists?(:user_roles, :active)
  end

  def align_warehouses
    add_column :warehouses, :uuid, :string, limit: 36 unless column_exists?(:warehouses, :uuid)
    add_column :warehouses, :active, :boolean, null: false, default: true unless column_exists?(:warehouses, :active)

    add_index :warehouses, :uuid, unique: true unless index_exists?(:warehouses, :uuid)
  end

  def align_storage_locations
    add_column :storage_locations, :warehouse_area_id, :bigint unless column_exists?(:storage_locations, :warehouse_area_id)
    add_column :storage_locations, :warehouse_zone_id, :bigint unless column_exists?(:storage_locations, :warehouse_zone_id)
    add_column :storage_locations, :rack_no, :string unless column_exists?(:storage_locations, :rack_no)
    add_column :storage_locations, :row_no, :string unless column_exists?(:storage_locations, :row_no)
    add_column :storage_locations, :level_no, :string unless column_exists?(:storage_locations, :level_no)
    add_column :storage_locations, :bin_type, :string unless column_exists?(:storage_locations, :bin_type)
    add_column :storage_locations, :capacity_volume, :decimal, precision: 18, scale: 4 unless column_exists?(:storage_locations, :capacity_volume)
    add_column :storage_locations, :active, :boolean, null: false, default: true unless column_exists?(:storage_locations, :active)
  end

  def align_yards
    add_column :yards, :active, :boolean, null: false, default: true unless column_exists?(:yards, :active)
  end

  def align_yard_zones
    add_column :yard_zones, :active, :boolean, null: false, default: true unless column_exists?(:yard_zones, :active)
  end

  def align_yard_slots
    add_column :yard_slots, :slot_code, :string, limit: 40 unless column_exists?(:yard_slots, :slot_code)
    add_column :yard_slots, :column_no, :string unless column_exists?(:yard_slots, :column_no)
    add_column :yard_slots, :active, :boolean, null: false, default: true unless column_exists?(:yard_slots, :active)
  end

  def align_vehicle_models
    add_column :vehicle_models, :name, :string, limit: 120 unless column_exists?(:vehicle_models, :name)
    add_column :vehicle_models, :body_type, :string unless column_exists?(:vehicle_models, :body_type)
    add_column :vehicle_models, :active, :boolean, null: false, default: true unless column_exists?(:vehicle_models, :active)
  end

  def align_vehicle_variants
    add_column :vehicle_variants, :active, :boolean, null: false, default: true unless column_exists?(:vehicle_variants, :active)
  end

  def align_dealers
    add_column :dealers, :uuid, :string, limit: 36 unless column_exists?(:dealers, :uuid)
    add_column :dealers, :active, :boolean, null: false, default: true unless column_exists?(:dealers, :active)

    add_index :dealers, :uuid, unique: true unless index_exists?(:dealers, :uuid)
  end

  def align_carriers
    add_column :carriers, :uuid, :string, limit: 36 unless column_exists?(:carriers, :uuid)
    add_column :carriers, :contact_person, :string unless column_exists?(:carriers, :contact_person)
    add_column :carriers, :tax_no, :string unless column_exists?(:carriers, :tax_no)
    add_column :carriers, :active, :boolean, null: false, default: true unless column_exists?(:carriers, :active)

    add_index :carriers, :uuid, unique: true unless index_exists?(:carriers, :uuid)
  end

  def align_rfid_tags
    add_column :rfid_tags, :tag_code, :string unless column_exists?(:rfid_tags, :tag_code)
    add_column :rfid_tags, :tag_type, :string unless column_exists?(:rfid_tags, :tag_type)
    add_column :rfid_tags, :activated_at, :datetime unless column_exists?(:rfid_tags, :activated_at)
    add_column :rfid_tags, :deactivated_at, :datetime unless column_exists?(:rfid_tags, :deactivated_at)
  end
end
