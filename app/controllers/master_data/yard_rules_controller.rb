class MasterData::YardRulesController < MasterData::BaseController
  before_action -> { authorize_module!("yard_rules", action_name) }
  before_action :set_yard_rule, only: [:show, :edit, :update]

  def index
    @page_title = "Master Yard Rule"
    @filters = filter_params
    load_references
    @yard_rules = scoped_yard_rules
  end

  def show
    @page_title = "Yard Rule Detail"
  end

  def new
    @page_title = "Add Yard Rule"
    load_references
    @yard_rule = YardRule.new(active: true, priority: 0)
  end

  def create
    @page_title = "Add Yard Rule"
    load_references
    @yard_rule = YardRule.new(yard_rule_params)

    if @yard_rule.save
      redirect_to master_data_yard_rule_path(@yard_rule), notice: "Yard rule created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Yard Rule"
    load_references
  end

  def update
    @page_title = "Edit Yard Rule"
    load_references

    if @yard_rule.update(yard_rule_params)
      redirect_to master_data_yard_rule_path(@yard_rule), notice: "Yard rule updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def scoped_yard_rules
    relation = YardRule.current.includes(:yard, :target_yard_zone).ordered
    relation = relation.where(yard_id: @filters[:yard_id]) if @filters[:yard_id].present?
    relation = relation.where(status: @filters[:status]) if @filters[:status].present?
    relation = relation.where("yard_rules.code ILIKE ?", "%#{@filters[:code]}%") if @filters[:code].present?
    relation
  end

  def set_yard_rule
    @yard_rule = YardRule.find_by_current_tenant(params[:id])
  end

  def load_references
    @yards = Yard.current.ordered
    @yard_zones = YardZone.includes(:yard).merge(Yard.current).ordered
  end

  def yard_rule_params
    params.require(:yard_rule).permit(:yard_id, :target_yard_zone_id, :code, :vehicle_model_code, :vehicle_variant_code, :storage_constraint, :priority, :active, :status)
  end

  def filter_params
    params.fetch(:filters, {}).permit(:yard_id, :code, :status)
  end
end
