class CreateRoleAccesses < ActiveRecord::Migration[8.1]
  def change
    return if table_exists?(:role_accesses)

    create_table :role_accesses do |t|
      t.references :role, null: false, foreign_key: true
      t.string :resource, null: false
      t.boolean :can_index, default: false, null: false
      t.boolean :can_show, default: false, null: false
      t.boolean :can_create, default: false, null: false
      t.boolean :can_update, default: false, null: false
      t.boolean :can_destroy, default: false, null: false
      t.boolean :can_export, default: false, null: false
      t.boolean :can_approve, default: false, null: false

      t.timestamps null: false
    end

    add_index :role_accesses, [:role_id, :resource], unique: true
  end
end
