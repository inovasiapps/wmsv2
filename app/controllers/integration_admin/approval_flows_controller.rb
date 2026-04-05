# frozen_string_literal: true

class IntegrationAdmin::ApprovalFlowsController < ModuleBaseController
  before_action -> { authorize_module!("approval_flows", action_name) }
  before_action :set_approval_flow, only: [:show, :edit, :update]

  def index
    @page_title = "Approval Matrix"
    @page_subtitle = "Integration & Admin"
    @approval_flows = ApprovalFlow.order(:module_code, :document_type, :name)
  end

  def show
    @page_title = "Approval Matrix Detail"
    @page_subtitle = "Integration & Admin"
  end

  def new
    @page_title = "Add Approval Matrix"
    @page_subtitle = "Integration & Admin"
    @approval_flow = ApprovalFlow.new(active: true)
  end

  def create
    @page_title = "Add Approval Matrix"
    @page_subtitle = "Integration & Admin"
    @approval_flow = ApprovalFlow.new(approval_flow_params)

    if @approval_flow.save
      redirect_to integration_admin_approval_flow_path(@approval_flow), notice: "Approval matrix created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Approval Matrix"
    @page_subtitle = "Integration & Admin"
  end

  def update
    @page_title = "Edit Approval Matrix"
    @page_subtitle = "Integration & Admin"

    if @approval_flow.update(approval_flow_params)
      redirect_to integration_admin_approval_flow_path(@approval_flow), notice: "Approval matrix updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_approval_flow
    @approval_flow = ApprovalFlow.find(params[:id])
  end

  def approval_flow_params
    params.require(:approval_flow).permit(:module_code, :document_type, :name, :active)
  end
end
