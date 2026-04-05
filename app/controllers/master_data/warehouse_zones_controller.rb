# frozen_string_literal: true

class MasterData::WarehouseZonesController < MasterData::BaseController
  before_action -> { authorize_module!("warehouse_zones", action_name) }
  before_action :set_warehouse_zone, only: [:show, :edit, :update]
  before_action :set_reference_data, only: [:new, :create, :edit, :update]

  def index
    @page_title = "Master Warehouse Zone"
    @warehouse_zones = WarehouseZone.includes(:warehouse, :warehouse_area).order(:code, :name)
  end

  def show
    @page_title = "Warehouse Zone Detail"
  end

  def new
    @page_title = "Add Warehouse Zone"
    @warehouse_zone = WarehouseZone.new(active: true, zone_type: "storage")
  end

  def create
    @page_title = "Add Warehouse Zone"
    @warehouse_zone = WarehouseZone.new(warehouse_zone_params)

    if @warehouse_zone.save
      redirect_to master_data_warehouse_zone_path(@warehouse_zone), notice: "Warehouse zone created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Warehouse Zone"
  end

  def update
    @page_title = "Edit Warehouse Zone"

    if @warehouse_zone.update(warehouse_zone_params)
      redirect_to master_data_warehouse_zone_path(@warehouse_zone), notice: "Warehouse zone updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_warehouse_zone
    @warehouse_zone = WarehouseZone.find(params[:id])
  end

  def set_reference_data
    @warehouses = Warehouse.current.ordered
    @warehouse_areas = WarehouseArea.order(:name)
  end

  def warehouse_zone_params
    params.require(:warehouse_zone).permit(:warehouse_id, :warehouse_area_id, :code, :name, :zone_type, :active)
  end
end
