# frozen_string_literal: true

class MasterData::InspectionTemplatesController < MasterData::BaseController
  before_action -> { authorize_module!("inspection_templates", action_name) }
  before_action :set_inspection_template, only: [:show, :edit, :update]

  def index
    @page_title = "Master Inspection Template"
    @inspection_templates = InspectionTemplate.includes(:inspection_template_items).order(:code, :name)
  end

  def show
    @page_title = "Inspection Template Detail"
  end

  def new
    @page_title = "Add Inspection Template"
    @inspection_template = InspectionTemplate.new(active: true)
  end

  def create
    @page_title = "Add Inspection Template"
    @inspection_template = InspectionTemplate.new(inspection_template_params)

    if @inspection_template.save
      redirect_to master_data_inspection_template_path(@inspection_template), notice: "Inspection template created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Inspection Template"
  end

  def update
    @page_title = "Edit Inspection Template"

    if @inspection_template.update(inspection_template_params)
      redirect_to master_data_inspection_template_path(@inspection_template), notice: "Inspection template updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_inspection_template
    @inspection_template = InspectionTemplate.find(params[:id])
  end

  def inspection_template_params
    params.require(:inspection_template).permit(:code, :name, :inspection_type, :active)
  end
end
