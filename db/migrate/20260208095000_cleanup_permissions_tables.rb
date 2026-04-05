class CleanupPermissionsTables < ActiveRecord::Migration[8.1]
  def change
    if table_exists?(:menu_permissions)
      remove_foreign_key :menu_permissions, :menus if foreign_key_exists?(:menu_permissions, :menus)
      remove_foreign_key :menu_permissions, :permissions if foreign_key_exists?(:menu_permissions, :permissions)
      drop_table :menu_permissions, if_exists: true
    end

    if table_exists?(:role_permissions)
      remove_foreign_key :role_permissions, :roles if foreign_key_exists?(:role_permissions, :roles)
      remove_foreign_key :role_permissions, :permissions if foreign_key_exists?(:role_permissions, :permissions)
      drop_table :role_permissions, if_exists: true
    end

    if table_exists?(:menu_items)
      remove_foreign_key :menu_items, :permissions if foreign_key_exists?(:menu_items, :permissions)
      remove_foreign_key :menu_items, column: :permission_id if foreign_key_exists?(:menu_items, column: :permission_id)
      remove_column :menu_items, :permission_id, :bigint if column_exists?(:menu_items, :permission_id)
      drop_table :menu_items, if_exists: true
    end

    drop_table :permissions, if_exists: true

    remove_column :menus, :resource, :string if column_exists?(:menus, :resource)
    remove_column :menus, :action, :string if column_exists?(:menus, :action)
  end
end
