class MasterData::WarehousesController < MasterData::BaseController
  before_action -> { authorize_module!("warehouses", action_name) }
  before_action :set_warehouse, only: [:show, :edit, :update]

  def index
    @page_title = "Master Warehouse"
    @filters = filter_params
    @warehouses = scoped_warehouses
  end

  def show
    @page_title = "Warehouse Detail"
  end

  def new
    @page_title = "Add Warehouse"
    @warehouse = Warehouse.new(active: true, warehouse_type: "internal")
  end

  def create
    @warehouse = Warehouse.new(warehouse_params)
    @page_title = "Add Warehouse"

    if @warehouse.save
      redirect_to master_data_warehouse_path(@warehouse), notice: "Warehouse created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Warehouse"
  end

  def update
    @page_title = "Edit Warehouse"

    if @warehouse.update(warehouse_params)
      redirect_to master_data_warehouse_path(@warehouse), notice: "Warehouse updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def scoped_warehouses
    relation = Warehouse.current.ordered
    relation = relation.where("code ILIKE ?", "%#{@filters[:code]}%") if @filters[:code].present?
    relation = relation.where("name ILIKE ?", "%#{@filters[:name]}%") if @filters[:name].present?
    relation = relation.where(warehouse_type: @filters[:warehouse_type]) if @filters[:warehouse_type].present?
    relation
  end

  def set_warehouse
    @warehouse = Warehouse.find_by_current_tenant(params[:id])
  end

  def warehouse_params
    params.require(:warehouse).permit(:code, :name, :warehouse_type, :uuid, :active, :status, :address)
  end

  def filter_params
    params.fetch(:filters, {}).permit(:code, :name, :warehouse_type)
  end
end
