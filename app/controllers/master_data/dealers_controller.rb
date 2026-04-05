class MasterData::DealersController < MasterData::BaseController
  before_action -> { authorize_module!("dealers", action_name) }
  before_action :set_dealer, only: [:show, :edit, :update]

  def index
    @page_title = "Master Dealer"
    @dealers = Dealer.current.ordered
  end

  def show
    @page_title = "Dealer Detail"
  end

  def new
    @page_title = "Add Dealer"
    @dealer = Dealer.new(active: true)
  end

  def create
    @page_title = "Add Dealer"
    @dealer = Dealer.new(dealer_params)
    if @dealer.save
      redirect_to master_data_dealer_path(@dealer), notice: "Dealer created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Dealer"
  end

  def update
    @page_title = "Edit Dealer"
    if @dealer.update(dealer_params)
      redirect_to master_data_dealer_path(@dealer), notice: "Dealer updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_dealer
    @dealer = Dealer.find_by_current_tenant(params[:id])
  end

  def dealer_params
    params.require(:dealer).permit(:dealer_code, :dealer_name, :uuid, :phone, :email, :address, :active, :status)
  end
end
