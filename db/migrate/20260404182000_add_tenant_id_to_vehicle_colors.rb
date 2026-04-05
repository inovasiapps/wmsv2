class AddTenantIdToVehicleColors < ActiveRecord::Migration[8.1]
  def up
    add_column :vehicle_colors, :tenant_id, :bigint unless column_exists?(:vehicle_colors, :tenant_id)
    add_index :vehicle_colors, [ :tenant_id, :code ], unique: true, name: "index_vehicle_colors_on_tenant_id_and_code" unless index_exists?(:vehicle_colors, "index_vehicle_colors_on_tenant_id_and_code")
    remove_index :vehicle_colors, name: "index_vehicle_colors_on_code" if index_exists?(:vehicle_colors, :code)
    change_column_null :vehicle_colors, :tenant_id, true
  end

  def down
    add_index :vehicle_colors, :code, unique: true unless index_exists?(:vehicle_colors, :code)
    remove_index :vehicle_colors, name: "index_vehicle_colors_on_tenant_id_and_code" if index_exists?(:vehicle_colors, "index_vehicle_colors_on_tenant_id_and_code")
    remove_column :vehicle_colors, :tenant_id if column_exists?(:vehicle_colors, :tenant_id)
  end
end
