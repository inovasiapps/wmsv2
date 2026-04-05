# frozen_string_literal: true

class MasterData::ReasonCodesController < MasterData::BaseController
  before_action -> { authorize_module!("reason_codes", action_name) }
  before_action :set_reason_code, only: [:show, :edit, :update]

  def index
    @page_title = "Master Reason Code"
    @reason_codes = ReasonCode.order(:module_code, :code, :name)
  end

  def show
    @page_title = "Reason Code Detail"
  end

  def new
    @page_title = "Add Reason Code"
    @reason_code = ReasonCode.new(active: true)
  end

  def create
    @page_title = "Add Reason Code"
    @reason_code = ReasonCode.new(reason_code_params)

    if @reason_code.save
      redirect_to master_data_reason_code_path(@reason_code), notice: "Reason code created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Reason Code"
  end

  def update
    @page_title = "Edit Reason Code"

    if @reason_code.update(reason_code_params)
      redirect_to master_data_reason_code_path(@reason_code), notice: "Reason code updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_reason_code
    @reason_code = ReasonCode.find(params[:id])
  end

  def reason_code_params
    params.require(:reason_code).permit(:module_code, :module, :code, :name, :reason_type, :active)
  end
end
