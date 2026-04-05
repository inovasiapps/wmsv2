# frozen_string_literal: true

class MasterData::InspectionTemplateItemsController < MasterData::BaseController
  before_action -> { authorize_module!("inspection_template_items", action_name) }
  before_action :set_inspection_template_item, only: [:show, :edit, :update]
  before_action :set_templates, only: [:new, :create, :edit, :update]

  def index
    @page_title = "Master Inspection Template Item"
    @inspection_template_items = InspectionTemplateItem.includes(:inspection_template).order(:inspection_template_id, :line_no, :item_no)
  end

  def show
    @page_title = "Inspection Template Item Detail"
  end

  def new
    @page_title = "Add Inspection Template Item"
    @inspection_template_item = InspectionTemplateItem.new(active: true, required_flag: false)
  end

  def create
    @page_title = "Add Inspection Template Item"
    @inspection_template_item = InspectionTemplateItem.new(inspection_template_item_params)

    if @inspection_template_item.save
      redirect_to master_data_inspection_template_item_path(@inspection_template_item), notice: "Inspection template item created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Inspection Template Item"
  end

  def update
    @page_title = "Edit Inspection Template Item"

    if @inspection_template_item.update(inspection_template_item_params)
      redirect_to master_data_inspection_template_item_path(@inspection_template_item), notice: "Inspection template item updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_inspection_template_item
    @inspection_template_item = InspectionTemplateItem.find(params[:id])
  end

  def set_templates
    @inspection_templates = InspectionTemplate.order(:name)
  end

  def inspection_template_item_params
    params.require(:inspection_template_item).permit(:inspection_template_id, :line_no, :item_no, :item_name, :item_type, :required_flag, :mandatory_flag, :active)
  end
end
