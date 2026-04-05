class MasterData::YardSlotsController < MasterData::BaseController
  before_action -> { authorize_module!("yard_slots", action_name) }
  before_action :set_yard_slot, only: [:show, :edit, :update]

  def index
    @page_title = "Master Yard Slot"
    @filters = filter_params
    @yard_zones = YardZone.includes(:yard).merge(Yard.current).ordered
    @yard_slots = scoped_yard_slots
  end

  def show
    @page_title = "Yard Slot Detail"
  end

  def new
    @page_title = "Add Yard Slot"
    @yard_zones = YardZone.includes(:yard).merge(Yard.current).ordered
    @yard_slot = YardSlot.new(active: true, occupancy_status: "empty", capacity_unit: 1)
  end

  def create
    @page_title = "Add Yard Slot"
    @yard_zones = YardZone.includes(:yard).merge(Yard.current).ordered
    @yard_slot = YardSlot.new(yard_slot_params)

    if @yard_slot.save
      redirect_to master_data_yard_slot_path(@yard_slot), notice: "Yard slot created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Yard Slot"
    @yard_zones = YardZone.includes(:yard).merge(Yard.current).ordered
  end

  def update
    @page_title = "Edit Yard Slot"
    @yard_zones = YardZone.includes(:yard).merge(Yard.current).ordered

    if @yard_slot.update(yard_slot_params)
      redirect_to master_data_yard_slot_path(@yard_slot), notice: "Yard slot updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def scoped_yard_slots
    relation = YardSlot.includes(yard_zone: :yard).joins(yard_zone: :yard).merge(Yard.current).ordered
    relation = relation.where(yard_zone_id: @filters[:yard_zone_id]) if @filters[:yard_zone_id].present?
    relation = relation.where("yard_slots.slot_code ILIKE ? OR yard_slots.code ILIKE ?", "%#{@filters[:code]}%", "%#{@filters[:code]}%") if @filters[:code].present?
    relation = relation.where(status: @filters[:status]) if @filters[:status].present?
    relation = relation.where(occupancy_status: @filters[:occupancy_status]) if @filters[:occupancy_status].present?
    relation
  end

  def set_yard_slot
    @yard_slot = YardSlot.joins(yard_zone: :yard).merge(Yard.current).find(params[:id])
  end

  def yard_slot_params
    params.require(:yard_slot).permit(:yard_zone_id, :slot_code, :code, :row_no, :column_no, :slot_no, :capacity_unit, :active, :status, :occupancy_status)
  end

  def filter_params
    params.fetch(:filters, {}).permit(:yard_zone_id, :code, :status, :occupancy_status)
  end
end
