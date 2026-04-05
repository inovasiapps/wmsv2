class MasterData::YardsController < MasterData::BaseController
  before_action -> { authorize_module!("yards", action_name) }
  before_action :set_yard, only: [:show, :edit, :update]

  def index
    @page_title = "Master Yard"
    @filters = filter_params
    @yards = scoped_yards
  end

  def show
    @page_title = "Yard Detail"
    @zones = @yard.yard_zones.order(:name, :code)
    @rules = @yard.yard_rules.order(:priority, :code)
  end

  def new
    @page_title = "Add Yard"
    @warehouses = Warehouse.current.ordered
    @yard = Yard.new(active: true)
  end

  def create
    @page_title = "Add Yard"
    @warehouses = Warehouse.current.ordered
    @yard = Yard.new(yard_params)

    if @yard.save
      redirect_to master_data_yard_path(@yard), notice: "Yard created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Yard"
    @warehouses = Warehouse.current.ordered
  end

  def update
    @page_title = "Edit Yard"
    @warehouses = Warehouse.current.ordered

    if @yard.update(yard_params)
      redirect_to master_data_yard_path(@yard), notice: "Yard updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def scoped_yards
    relation = Yard.current.includes(:warehouse).ordered
    relation = relation.where(warehouse_id: @filters[:warehouse_id]) if @filters[:warehouse_id].present?
    relation = relation.where("yards.code ILIKE ?", "%#{@filters[:code]}%") if @filters[:code].present?
    relation = relation.where(status: @filters[:status]) if @filters[:status].present?
    relation
  end

  def set_yard
    @yard = Yard.find_by_current_tenant(params[:id])
  end

  def yard_params
    params.require(:yard).permit(:warehouse_id, :code, :name, :yard_type, :active, :status)
  end

  def filter_params
    params.fetch(:filters, {}).permit(:warehouse_id, :code, :status)
  end
end
