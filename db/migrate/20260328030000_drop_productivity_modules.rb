class DropProductivityModules < ActiveRecord::Migration[8.1]
  def up
    drop_table :productivity_pinboard_notes, if_exists: true
    drop_table :productivity_todo_items, if_exists: true
  end

  def down
    raise ActiveRecord::IrreversibleMigration, "Productivity modules were intentionally removed."
  end
end
