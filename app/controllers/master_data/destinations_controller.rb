# frozen_string_literal: true

class MasterData::DestinationsController < MasterData::BaseController
  before_action -> { authorize_module!("destinations", action_name) }
  before_action :set_destination, only: [:show, :edit, :update]

  def index
    @page_title = "Master Destination"
    @destinations = Destination.order(:code, :name)
  end

  def show
    @page_title = "Destination Detail"
  end

  def new
    @page_title = "Add Destination"
    @destination = Destination.new(active: true)
  end

  def create
    @page_title = "Add Destination"
    @destination = Destination.new(destination_params)

    if @destination.save
      redirect_to master_data_destination_path(@destination), notice: "Destination created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Destination"
  end

  def update
    @page_title = "Edit Destination"

    if @destination.update(destination_params)
      redirect_to master_data_destination_path(@destination), notice: "Destination updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_destination
    @destination = Destination.find(params[:id])
  end

  def destination_params
    params.require(:destination).permit(:code, :name, :destination_type, :city, :address, :active)
  end
end
