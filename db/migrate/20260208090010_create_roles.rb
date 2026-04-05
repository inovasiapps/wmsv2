class CreateRoles < ActiveRecord::Migration[8.1]
  def change
    return if table_exists?(:roles)

    create_table :roles do |t|
      t.string :name, null: false
      t.text :description

      t.timestamps null: false
    end

    add_index :roles, :name, unique: true
  end
end
