# frozen_string_literal: true

class MasterData::VehicleStatusesController < MasterData::BaseController
  before_action -> { authorize_module!("vehicle_statuses", action_name) }
  before_action :set_vehicle_status, only: [:show, :edit, :update]

  def index
    @page_title = "Master Vehicle Status"
    @vehicle_statuses = VehicleStatus.order(:sequence_no, :code, :name)
  end

  def show
    @page_title = "Vehicle Status Detail"
  end

  def new
    @page_title = "Add Vehicle Status"
    @vehicle_status = VehicleStatus.new(active: true)
  end

  def create
    @page_title = "Add Vehicle Status"
    @vehicle_status = VehicleStatus.new(vehicle_status_params)

    if @vehicle_status.save
      redirect_to master_data_vehicle_status_path(@vehicle_status), notice: "Vehicle status created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Vehicle Status"
  end

  def update
    @page_title = "Edit Vehicle Status"

    if @vehicle_status.update(vehicle_status_params)
      redirect_to master_data_vehicle_status_path(@vehicle_status), notice: "Vehicle status updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_vehicle_status
    @vehicle_status = VehicleStatus.find(params[:id])
  end

  def vehicle_status_params
    params.require(:vehicle_status).permit(:code, :name, :category, :category_code, :sequence_no, :active)
  end
end
