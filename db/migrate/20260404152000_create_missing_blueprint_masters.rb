class CreateMissingBlueprintMasters < ActiveRecord::Migration[8.1]
  def change
    create_permissions
    create_role_permissions
    create_wms_masters
    create_vehicle_masters
    align_existing_yard_tables
  end

  private

  def create_permissions
    return if table_exists?(:permissions)

    create_table :permissions do |t|
      t.string :module_code, null: false
      t.string :action_code, null: false
      t.string :name, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end

    add_index :permissions, %i[module_code action_code], unique: true
  end

  def create_role_permissions
    return if table_exists?(:role_permissions)

    create_table :role_permissions do |t|
      t.references :role, null: false, foreign_key: true
      t.references :permission, null: false, foreign_key: true
      t.timestamps
    end

    add_index :role_permissions, %i[role_id permission_id], unique: true
  end

  def create_wms_masters
    create_table :part_categories do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.text :description
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:part_categories)
    add_index :part_categories, :code, unique: true unless index_exists?(:part_categories, :code)

    create_table :uoms do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:uoms)
    add_index :uoms, :code, unique: true unless index_exists?(:uoms, :code)

    create_table :suppliers do |t|
      t.string :uuid, limit: 36, null: false
      t.string :code, null: false
      t.string :name, null: false
      t.string :supplier_type, null: false
      t.text :address
      t.string :contact_person
      t.string :phone
      t.string :email
      t.string :tax_no
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:suppliers)
    add_index :suppliers, :uuid, unique: true unless index_exists?(:suppliers, :uuid)
    add_index :suppliers, :code, unique: true unless index_exists?(:suppliers, :code)

    create_table :packaging_types do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.decimal :qty_per_box, precision: 18, scale: 4
      t.decimal :qty_per_pallet, precision: 18, scale: 4
      t.text :description
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:packaging_types)
    add_index :packaging_types, :code, unique: true unless index_exists?(:packaging_types, :code)

    create_table :parts do |t|
      t.string :uuid, limit: 36, null: false
      t.string :part_no, null: false
      t.string :part_name, null: false
      t.string :part_alias
      t.references :part_category, null: false, foreign_key: true
      t.references :uom, null: false, foreign_key: true
      t.references :packaging_type, foreign_key: true
      t.string :barcode
      t.string :qr_code
      t.boolean :lot_required, null: false, default: false
      t.boolean :serial_required, null: false, default: false
      t.integer :shelf_life_days
      t.decimal :min_stock, precision: 18, scale: 4
      t.decimal :max_stock, precision: 18, scale: 4
      t.decimal :safety_stock, precision: 18, scale: 4
      t.boolean :active, null: false, default: true
      t.bigint :created_by
      t.bigint :updated_by
      t.timestamps
    end unless table_exists?(:parts)
    add_index :parts, :uuid, unique: true unless index_exists?(:parts, :uuid)
    add_index :parts, :part_no, unique: true unless index_exists?(:parts, :part_no)

    create_table :part_supplier_maps do |t|
      t.references :part, null: false, foreign_key: true
      t.references :supplier, null: false, foreign_key: true
      t.string :supplier_part_no
      t.boolean :is_primary, null: false, default: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:part_supplier_maps)
    add_index :part_supplier_maps, %i[part_id supplier_id], unique: true unless index_exists?(:part_supplier_maps, %i[part_id supplier_id])

    create_table :warehouse_areas do |t|
      t.references :warehouse, null: false, foreign_key: true
      t.string :code, null: false
      t.string :name, null: false
      t.string :area_type, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:warehouse_areas)
    add_index :warehouse_areas, %i[warehouse_id code], unique: true unless index_exists?(:warehouse_areas, %i[warehouse_id code])

    create_table :warehouse_zones do |t|
      t.references :warehouse, null: false, foreign_key: true
      t.references :warehouse_area, foreign_key: true
      t.string :code, null: false
      t.string :name, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:warehouse_zones)
    add_index :warehouse_zones, %i[warehouse_id code], unique: true unless index_exists?(:warehouse_zones, %i[warehouse_id code])

    create_table :warehouse_locations do |t|
      t.references :warehouse, null: false, foreign_key: true
      t.references :warehouse_area, foreign_key: true
      t.references :warehouse_zone, foreign_key: true
      t.string :code, null: false
      t.string :rack_no
      t.string :row_no
      t.string :level_no
      t.string :bin_type
      t.decimal :capacity_qty, precision: 18, scale: 4
      t.decimal :capacity_volume, precision: 18, scale: 4
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:warehouse_locations)
    add_index :warehouse_locations, %i[warehouse_id code], unique: true unless index_exists?(:warehouse_locations, %i[warehouse_id code])

    create_table :inventory_statuses do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.boolean :available_flag, null: false, default: true
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:inventory_statuses)
    add_index :inventory_statuses, :code, unique: true unless index_exists?(:inventory_statuses, :code)

    create_table :qc_statuses do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:qc_statuses)
    add_index :qc_statuses, :code, unique: true unless index_exists?(:qc_statuses, :code)

    create_table :production_lines do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.string :area_name
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:production_lines)
    add_index :production_lines, :code, unique: true unless index_exists?(:production_lines, :code)

    create_table :reason_codes do |t|
      t.string :module_code, null: false
      t.string :code, null: false
      t.string :name, null: false
      t.string :reason_type, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:reason_codes)
    add_index :reason_codes, %i[module_code code], unique: true unless index_exists?(:reason_codes, %i[module_code code])
  end

  def create_vehicle_masters
    create_table :vehicle_colors do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:vehicle_colors)
    add_index :vehicle_colors, :code, unique: true unless index_exists?(:vehicle_colors, :code)

    create_table :vehicle_statuses do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.string :category, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:vehicle_statuses)
    add_index :vehicle_statuses, :code, unique: true unless index_exists?(:vehicle_statuses, :code)

    create_table :hold_reasons do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:hold_reasons)
    add_index :hold_reasons, :code, unique: true unless index_exists?(:hold_reasons, :code)

    create_table :damage_types do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.string :severity_level
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:damage_types)
    add_index :damage_types, :code, unique: true unless index_exists?(:damage_types, :code)

    create_table :inspection_templates do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.string :inspection_type, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:inspection_templates)
    add_index :inspection_templates, :code, unique: true unless index_exists?(:inspection_templates, :code)

    create_table :inspection_template_items do |t|
      t.references :inspection_template, null: false, foreign_key: true
      t.integer :line_no, null: false
      t.string :item_name, null: false
      t.string :item_type, null: false
      t.boolean :required_flag, null: false, default: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:inspection_template_items)
    add_index :inspection_template_items, %i[inspection_template_id line_no], unique: true, name: "index_inspection_template_items_on_template_and_line" unless index_exists?(:inspection_template_items, %i[inspection_template_id line_no], name: "index_inspection_template_items_on_template_and_line")

    create_table :car_carriers do |t|
      t.references :supplier, foreign_key: true
      t.string :code, null: false
      t.string :name, null: false
      t.string :contact_person
      t.string :phone
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:car_carriers)
    add_index :car_carriers, :code, unique: true unless index_exists?(:car_carriers, :code)

    create_table :towing_companies do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:towing_companies)
    add_index :towing_companies, :code, unique: true unless index_exists?(:towing_companies, :code)

    create_table :destinations do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.string :destination_type, null: false
      t.string :city
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:destinations)
    add_index :destinations, :code, unique: true unless index_exists?(:destinations, :code)

    create_table :yard_areas do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.string :site_type, null: false
      t.integer :capacity_unit
      t.boolean :active, null: false, default: true
      t.timestamps
    end unless table_exists?(:yard_areas)
    add_index :yard_areas, :code, unique: true unless index_exists?(:yard_areas, :code)
  end

  def align_existing_yard_tables
    unless column_exists?(:yard_zones, :yard_area_id)
      add_reference :yard_zones, :yard_area, foreign_key: true
    end
    add_column :yard_zones, :capacity_unit, :integer unless column_exists?(:yard_zones, :capacity_unit)

    unless column_exists?(:yard_slots, :yard_area_id)
      add_reference :yard_slots, :yard_area, foreign_key: true
    end
    add_column :yard_slots, :slot_type, :string unless column_exists?(:yard_slots, :slot_type)
    add_column :yard_slots, :occupied_unit, :integer, null: false, default: 0 unless column_exists?(:yard_slots, :occupied_unit)

    unless column_exists?(:yard_rules, :yard_area_id)
      add_reference :yard_rules, :yard_area, foreign_key: true
    end
    add_column :yard_rules, :rule_name, :string unless column_exists?(:yard_rules, :rule_name)
    add_reference :yard_rules, :model, foreign_key: { to_table: :vehicle_models } unless column_exists?(:yard_rules, :model_id)
    add_reference :yard_rules, :variant, foreign_key: { to_table: :vehicle_variants } unless column_exists?(:yard_rules, :variant_id)
    add_column :yard_rules, :priority_no, :integer unless column_exists?(:yard_rules, :priority_no)
    add_column :yard_rules, :storage_constraint_json, :jsonb unless column_exists?(:yard_rules, :storage_constraint_json)
  end
end
