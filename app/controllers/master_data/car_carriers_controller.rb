# frozen_string_literal: true

class MasterData::CarCarriersController < MasterData::BaseController
  before_action -> { authorize_module!("car_carriers", action_name) }
  before_action :set_car_carrier, only: [:show, :edit, :update]
  before_action :set_suppliers, only: [:new, :create, :edit, :update]

  def index
    @page_title = "Master Car Carrier"
    @car_carriers = CarCarrier.includes(:supplier).order(:code, :name)
  end

  def show
    @page_title = "Car Carrier Detail"
  end

  def new
    @page_title = "Add Car Carrier"
    @car_carrier = CarCarrier.new(active: true)
  end

  def create
    @page_title = "Add Car Carrier"
    @car_carrier = CarCarrier.new(car_carrier_params)

    if @car_carrier.save
      redirect_to master_data_car_carrier_path(@car_carrier), notice: "Car carrier created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Car Carrier"
  end

  def update
    @page_title = "Edit Car Carrier"

    if @car_carrier.update(car_carrier_params)
      redirect_to master_data_car_carrier_path(@car_carrier), notice: "Car carrier updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_car_carrier
    @car_carrier = CarCarrier.find(params[:id])
  end

  def set_suppliers
    @suppliers = Supplier.order(:name)
  end

  def car_carrier_params
    params.require(:car_carrier).permit(:supplier_id, :code, :name, :contact_person, :phone, :email, :active)
  end
end
