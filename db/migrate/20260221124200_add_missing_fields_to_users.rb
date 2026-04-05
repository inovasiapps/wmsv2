class AddMissingFieldsToUsers < ActiveRecord::Migration[8.1]
  def change
    unless table_exists?(:tenants)
      create_table :tenants do |t|
        t.string :name, null: false, limit: 120
        t.string :code, null: false, limit: 40
        t.string :timezone, null: false, limit: 50, default: "Asia/Jakarta"
        t.string :status, null: false, limit: 20, default: "active"
        t.timestamps
      end

      add_index :tenants, :code, unique: true
    end

    add_reference :users, :tenant, null: true, foreign_key: true unless column_exists?(:users, :tenant_id)

    add_column :users, :role, :string, null: true, limit: 20 unless column_exists?(:users, :role)
    add_column :users, :user_status, :string, null: true, limit: 20 unless column_exists?(:users, :user_status)

    reversible do |dir|
      dir.up do
        now_sql = postgresql? ? "CURRENT_TIMESTAMP" : "NOW()"

        if postgresql?
          execute <<-SQL
            INSERT INTO tenants (name, code, timezone, status, created_at, updated_at)
            VALUES ('Default Tenant', 'DEFAULT', 'Asia/Jakarta', 'active', #{now_sql}, #{now_sql})
            ON CONFLICT (code) DO NOTHING
          SQL
        else
          execute <<-SQL
            INSERT IGNORE INTO tenants (name, code, timezone, status, created_at, updated_at)
            VALUES ('Default Tenant', 'DEFAULT', 'Asia/Jakarta', 'active', #{now_sql}, #{now_sql})
          SQL
        end

        default_tenant_id = select_value("SELECT id FROM tenants WHERE code = 'DEFAULT' LIMIT 1")

        execute <<-SQL
          UPDATE users SET tenant_id = #{default_tenant_id}
          WHERE tenant_id IS NULL
        SQL

        execute <<-SQL
          UPDATE users SET 
            role = COALESCE(role, 'admin'),
            user_status = COALESCE(user_status, 'active')
          WHERE role IS NULL OR user_status IS NULL
        SQL
      end
    end

    change_column_null :users, :tenant_id, false if column_exists?(:users, :tenant_id)
    change_column_null :users, :role, false if column_exists?(:users, :role)
    change_column_null :users, :user_status, false if column_exists?(:users, :user_status)

    add_index :users, [:tenant_id, :email], unique: true unless index_exists?(:users, [:tenant_id, :email])
  end

  private

  def postgresql?
    connection.adapter_name.casecmp("PostgreSQL").zero?
  end
end
