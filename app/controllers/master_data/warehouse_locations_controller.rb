# frozen_string_literal: true

class MasterData::WarehouseLocationsController < MasterData::BaseController
  before_action -> { authorize_module!("warehouse_locations", action_name) }
  before_action :set_warehouse_location, only: [:show, :edit, :update]
  before_action :set_reference_data, only: [:new, :create, :edit, :update]

  def index
    @page_title = "Master Warehouse Location"
    @warehouse_locations = WarehouseLocation.includes(:warehouse, :warehouse_area, :warehouse_zone).order(:code)
  end

  def show
    @page_title = "Warehouse Location Detail"
  end

  def new
    @page_title = "Add Warehouse Location"
    @warehouse_location = WarehouseLocation.new(active: true)
  end

  def create
    @page_title = "Add Warehouse Location"
    @warehouse_location = WarehouseLocation.new(warehouse_location_params)

    if @warehouse_location.save
      redirect_to master_data_warehouse_location_path(@warehouse_location), notice: "Warehouse location created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Warehouse Location"
  end

  def update
    @page_title = "Edit Warehouse Location"

    if @warehouse_location.update(warehouse_location_params)
      redirect_to master_data_warehouse_location_path(@warehouse_location), notice: "Warehouse location updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_warehouse_location
    @warehouse_location = WarehouseLocation.find(params[:id])
  end

  def set_reference_data
    @warehouses = Warehouse.current.ordered
    @warehouse_areas = WarehouseArea.order(:name)
    @warehouse_zones = WarehouseZone.order(:name)
  end

  def warehouse_location_params
    params.require(:warehouse_location).permit(:warehouse_id, :warehouse_area_id, :warehouse_zone_id, :code, :rack_no, :row_no,
                                               :level_no, :bin_type, :capacity_qty, :capacity_volume, :active)
  end
end
