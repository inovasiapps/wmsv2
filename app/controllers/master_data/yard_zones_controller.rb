class MasterData::YardZonesController < MasterData::BaseController
  before_action -> { authorize_module!("yard_zones", action_name) }
  before_action :set_yard_zone, only: [:show, :edit, :update]

  def index
    @page_title = "Master Yard Zone"
    @filters = filter_params
    @yards = Yard.current.ordered
    @yard_zones = scoped_yard_zones
  end

  def show
    @page_title = "Yard Zone Detail"
    @slots = @yard_zone.yard_slots.order(:row_no, :column_no, :slot_code)
  end

  def new
    @page_title = "Add Yard Zone"
    @yards = Yard.current.ordered
    @yard_zone = YardZone.new(active: true)
  end

  def create
    @page_title = "Add Yard Zone"
    @yards = Yard.current.ordered
    @yard_zone = YardZone.new(yard_zone_params)

    if @yard_zone.save
      redirect_to master_data_yard_zone_path(@yard_zone), notice: "Yard zone created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Yard Zone"
    @yards = Yard.current.ordered
  end

  def update
    @page_title = "Edit Yard Zone"
    @yards = Yard.current.ordered

    if @yard_zone.update(yard_zone_params)
      redirect_to master_data_yard_zone_path(@yard_zone), notice: "Yard zone updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def scoped_yard_zones
    relation = YardZone.includes(:yard).merge(Yard.current).ordered
    relation = relation.where(yard_id: @filters[:yard_id]) if @filters[:yard_id].present?
    relation = relation.where("yard_zones.code ILIKE ?", "%#{@filters[:code]}%") if @filters[:code].present?
    relation = relation.where(status: @filters[:status]) if @filters[:status].present?
    relation
  end

  def set_yard_zone
    @yard_zone = YardZone.joins(:yard).merge(Yard.current).find(params[:id])
  end

  def yard_zone_params
    params.require(:yard_zone).permit(:yard_id, :code, :name, :zone_type, :capacity, :active, :status)
  end

  def filter_params
    params.fetch(:filters, {}).permit(:yard_id, :code, :status)
  end
end
