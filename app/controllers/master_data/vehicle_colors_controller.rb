# frozen_string_literal: true

class MasterData::VehicleColorsController < MasterData::BaseController
  before_action -> { authorize_module!("vehicle_colors", action_name) }
  before_action :set_vehicle_color, only: [ :show, :edit, :update ]

  def index
    @page_title = "Master Vehicle Color"
    @vehicle_colors = VehicleColor.current.ordered
  end

  def show
    @page_title = "Vehicle Color Detail"
  end

  def new
    @page_title = "Add Vehicle Color"
    @vehicle_color = VehicleColor.new(active: true)
  end

  def create
    @page_title = "Add Vehicle Color"
    @vehicle_color = VehicleColor.new(vehicle_color_params)
    if @vehicle_color.save
      redirect_to master_data_vehicle_color_path(@vehicle_color), notice: "Vehicle color created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Vehicle Color"
  end

  def update
    @page_title = "Edit Vehicle Color"
    if @vehicle_color.update(vehicle_color_params)
      redirect_to master_data_vehicle_color_path(@vehicle_color), notice: "Vehicle color updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_vehicle_color
    @vehicle_color = VehicleColor.find_by_current_tenant(params[:id])
  end

  def vehicle_color_params
    params.require(:vehicle_color).permit(:code, :name, :color_hex, :active)
  end
end
