class RenameVehicleModelNameToDisplayName < ActiveRecord::Migration[8.0]
  def change
    rename_column :vehicle_models, :model_name, :display_name
  end
end
