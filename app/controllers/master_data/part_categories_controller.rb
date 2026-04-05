# frozen_string_literal: true

class MasterData::PartCategoriesController < MasterData::BaseController
  before_action -> { authorize_module!("part_categories", action_name) }
  before_action :set_part_category, only: [ :show, :edit, :update ]

  def index
    @page_title = "Master Part Category"
    @part_categories = PartCategory.order(:code, :name)
  end

  def show
    @page_title = "Part Category Detail"
  end

  def new
    @page_title = "Add Part Category"
    @part_category = PartCategory.new(active: true)
  end

  def create
    @page_title = "Add Part Category"
    @part_category = PartCategory.new(part_category_params)

    if @part_category.save
      redirect_to master_data_part_category_path(@part_category), notice: "Part category created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Part Category"
  end

  def update
    @page_title = "Edit Part Category"

    if @part_category.update(part_category_params)
      redirect_to master_data_part_category_path(@part_category), notice: "Part category updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_part_category
    @part_category = PartCategory.find(params[:id])
  end

  def part_category_params
    params.require(:part_category).permit(:code, :name, :description, :active)
  end
end
