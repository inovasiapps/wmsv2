class CreateUserRoles < ActiveRecord::Migration[8.1]
  def change
    return if table_exists?(:user_roles)

    create_table :user_roles do |t|
      t.references :user, null: false, foreign_key: true
      t.references :role, null: false, foreign_key: true

      t.timestamps null: false
    end

    add_index :user_roles, [:user_id, :role_id], unique: true
  end
end
