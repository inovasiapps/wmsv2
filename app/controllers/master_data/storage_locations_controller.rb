class MasterData::StorageLocationsController < MasterData::BaseController
  before_action -> { authorize_module!("storage_locations", action_name) }
  before_action :set_storage_location, only: [:show, :edit, :update]

  def index
    @page_title = "Master Storage Location"
    @filters = filter_params
    @warehouses = Warehouse.current.ordered
    @storage_locations = scoped_storage_locations
  end

  def show
    @page_title = "Storage Location Detail"
  end

  def new
    @page_title = "Add Storage Location"
    @warehouses = Warehouse.current.ordered
    @storage_location = StorageLocation.new(active: true, location_type: "storage")
  end

  def create
    @storage_location = StorageLocation.new(storage_location_params)
    @page_title = "Add Storage Location"
    @warehouses = Warehouse.current.ordered

    if @storage_location.save
      redirect_to master_data_storage_location_path(@storage_location),
                  notice: "Storage location created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Storage Location"
    @warehouses = Warehouse.current.ordered
  end

  def update
    @page_title = "Edit Storage Location"
    @warehouses = Warehouse.current.ordered

    if @storage_location.update(storage_location_params)
      redirect_to master_data_storage_location_path(@storage_location),
                  notice: "Storage location updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def scoped_storage_locations
    relation = StorageLocation.current.includes(:warehouse).references(:warehouse).ordered
    relation = relation.where(warehouse_id: @filters[:warehouse_id]) if @filters[:warehouse_id].present?
    relation = relation.where("storage_locations.code ILIKE ?", "%#{@filters[:code]}%") if @filters[:code].present?
    relation = relation.where(location_type: @filters[:location_type]) if @filters[:location_type].present?
    relation = relation.where(status: @filters[:status]) if @filters[:status].present?
    relation
  end

  def set_storage_location
    @storage_location = StorageLocation.find_by_current_tenant(params[:id])
  end

  def storage_location_params
    params.require(:storage_location).permit(
      :warehouse_id,
      :code,
      :name,
      :location_type,
      :warehouse_area_id,
      :warehouse_zone_id,
      :rack_no,
      :row_no,
      :level_no,
      :bin_type,
      :capacity_qty,
      :capacity_volume,
      :active,
      :status
    )
  end

  def filter_params
    params.fetch(:filters, {}).permit(:warehouse_id, :code, :location_type, :status)
  end
end
