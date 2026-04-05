# frozen_string_literal: true

class MasterData::HoldReasonsController < MasterData::BaseController
  before_action -> { authorize_module!("hold_reasons", action_name) }
  before_action :set_hold_reason, only: [:show, :edit, :update]

  def index
    @page_title = "Master Hold Reason"
    @hold_reasons = HoldReason.order(:code, :name)
  end

  def show
    @page_title = "Hold Reason Detail"
  end

  def new
    @page_title = "Add Hold Reason"
    @hold_reason = HoldReason.new(active: true)
  end

  def create
    @page_title = "Add Hold Reason"
    @hold_reason = HoldReason.new(hold_reason_params)

    if @hold_reason.save
      redirect_to master_data_hold_reason_path(@hold_reason), notice: "Hold reason created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Hold Reason"
  end

  def update
    @page_title = "Edit Hold Reason"

    if @hold_reason.update(hold_reason_params)
      redirect_to master_data_hold_reason_path(@hold_reason), notice: "Hold reason updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_hold_reason
    @hold_reason = HoldReason.find(params[:id])
  end

  def hold_reason_params
    params.require(:hold_reason).permit(:code, :name, :active)
  end
end
