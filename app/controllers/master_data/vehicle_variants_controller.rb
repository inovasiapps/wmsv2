class MasterData::VehicleVariantsController < MasterData::BaseController
  before_action -> { authorize_module!("vehicle_variants", action_name) }
  before_action :set_vehicle_variant, only: [:show, :edit, :update]
  before_action :load_vehicle_models, only: [:new, :create, :edit, :update]

  def index
    @page_title = "Master Vehicle Variant"
    @vehicle_variants = VehicleVariant.current.ordered
  end

  def show
    @page_title = "Vehicle Variant Detail"
  end

  def new
    @page_title = "Add Vehicle Variant"
    @vehicle_variant = VehicleVariant.new(active: true)
  end

  def create
    @page_title = "Add Vehicle Variant"
    @vehicle_variant = VehicleVariant.new(vehicle_variant_params)
    if @vehicle_variant.save
      redirect_to master_data_vehicle_variant_path(@vehicle_variant), notice: "Vehicle variant created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Vehicle Variant"
  end

  def update
    @page_title = "Edit Vehicle Variant"
    if @vehicle_variant.update(vehicle_variant_params)
      redirect_to master_data_vehicle_variant_path(@vehicle_variant), notice: "Vehicle variant updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_vehicle_variant
    @vehicle_variant = VehicleVariant.find_by_current_tenant(params[:id])
  end

  def load_vehicle_models
    @vehicle_models = VehicleModel.current.ordered
  end

  def vehicle_variant_params
    params.require(:vehicle_variant).permit(:vehicle_model_id, :variant_code, :variant_name, :color_code, :active, :status)
  end
end
