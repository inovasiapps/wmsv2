class MasterData::CarriersController < MasterData::BaseController
  before_action -> { authorize_module!("carriers", action_name) }
  before_action :set_carrier, only: [:show, :edit, :update]

  def index
    @page_title = "Master Carrier"
    @carriers = Carrier.current.ordered
  end

  def show
    @page_title = "Carrier Detail"
  end

  def new
    @page_title = "Add Carrier"
    @carrier = Carrier.new(active: true, carrier_type: "car_carrier")
  end

  def create
    @page_title = "Add Carrier"
    @carrier = Carrier.new(carrier_params)
    if @carrier.save
      redirect_to master_data_carrier_path(@carrier), notice: "Carrier created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Carrier"
  end

  def update
    @page_title = "Edit Carrier"
    if @carrier.update(carrier_params)
      redirect_to master_data_carrier_path(@carrier), notice: "Carrier updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_carrier
    @carrier = Carrier.find_by_current_tenant(params[:id])
  end

  def carrier_params
    params.require(:carrier).permit(:carrier_code, :carrier_name, :uuid, :carrier_type, :contact_person, :tax_no, :phone, :email, :address, :active, :status)
  end
end
