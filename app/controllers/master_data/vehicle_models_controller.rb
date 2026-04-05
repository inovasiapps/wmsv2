class MasterData::VehicleModelsController < MasterData::BaseController
  before_action -> { authorize_module!("vehicle_models", action_name) }
  before_action :set_vehicle_model, only: [:show, :edit, :update]

  def index
    @page_title = "Master Vehicle Model"
    @vehicle_models = VehicleModel.current.ordered
  end

  def show
    @page_title = "Vehicle Model Detail"
  end

  def new
    @page_title = "Add Vehicle Model"
    @vehicle_model = VehicleModel.new(active: true)
  end

  def create
    @page_title = "Add Vehicle Model"
    @vehicle_model = VehicleModel.new(vehicle_model_params)
    if @vehicle_model.save
      redirect_to master_data_vehicle_model_path(@vehicle_model), notice: "Vehicle model created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Vehicle Model"
  end

  def update
    @page_title = "Edit Vehicle Model"
    if @vehicle_model.update(vehicle_model_params)
      redirect_to master_data_vehicle_model_path(@vehicle_model), notice: "Vehicle model updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_vehicle_model
    @vehicle_model = VehicleModel.find_by_current_tenant(params[:id])
  end

  def vehicle_model_params
    params.require(:vehicle_model).permit(:model_code, :name, :display_name, :brand_name, :body_type, :active, :status)
  end
end
