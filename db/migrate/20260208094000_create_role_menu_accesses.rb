class CreateRoleMenuAccesses < ActiveRecord::Migration[8.1]
  def change
    return if table_exists?(:role_menu_accesses)

    create_table :role_menu_accesses do |t|
      t.references :role, null: false, foreign_key: true
      t.references :menu, null: false, foreign_key: true
      t.boolean :visible, default: false, null: false

      t.timestamps null: false
    end

    add_index :role_menu_accesses, [:role_id, :menu_id], unique: true
  end
end
