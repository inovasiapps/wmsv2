# frozen_string_literal: true

class MasterData::WarehouseAreasController < MasterData::BaseController
  before_action -> { authorize_module!("warehouse_areas", action_name) }
  before_action :set_warehouse_area, only: [:show, :edit, :update]
  before_action :set_warehouses, only: [:new, :create, :edit, :update]

  def index
    @page_title = "Master Warehouse Area"
    @warehouse_areas = WarehouseArea.includes(:warehouse).order(:code, :name)
  end

  def show
    @page_title = "Warehouse Area Detail"
  end

  def new
    @page_title = "Add Warehouse Area"
    @warehouse_area = WarehouseArea.new(active: true)
  end

  def create
    @page_title = "Add Warehouse Area"
    @warehouse_area = WarehouseArea.new(warehouse_area_params)

    if @warehouse_area.save
      redirect_to master_data_warehouse_area_path(@warehouse_area), notice: "Warehouse area created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Warehouse Area"
  end

  def update
    @page_title = "Edit Warehouse Area"

    if @warehouse_area.update(warehouse_area_params)
      redirect_to master_data_warehouse_area_path(@warehouse_area), notice: "Warehouse area updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_warehouse_area
    @warehouse_area = WarehouseArea.find(params[:id])
  end

  def set_warehouses
    @warehouses = Warehouse.current.ordered
  end

  def warehouse_area_params
    params.require(:warehouse_area).permit(:warehouse_id, :code, :name, :area_type, :active)
  end
end
