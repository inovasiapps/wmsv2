class CreateMenus < ActiveRecord::Migration[8.1]
  def change
    return if table_exists?(:menus)

    create_table :menus do |t|
      t.string :name, null: false
      t.string :path
      t.string :icon
      t.integer :position, default: 0
      t.integer :status, default: 1
      t.datetime :deleted_at
      t.references :parent, foreign_key: { to_table: :menus }

      t.timestamps null: false
    end

    add_index :menus, :parent_id
  end
end
