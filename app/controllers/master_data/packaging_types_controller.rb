# frozen_string_literal: true

class MasterData::PackagingTypesController < MasterData::BaseController
  before_action -> { authorize_module!("packaging_types", action_name) }
  before_action :set_packaging_type, only: [:show, :edit, :update]

  def index
    @page_title = "Master Packaging Type"
    @packaging_types = PackagingType.order(:code, :name)
  end

  def show
    @page_title = "Packaging Type Detail"
  end

  def new
    @page_title = "Add Packaging Type"
    @packaging_type = PackagingType.new(active: true)
  end

  def create
    @page_title = "Add Packaging Type"
    @packaging_type = PackagingType.new(packaging_type_params)

    if @packaging_type.save
      redirect_to master_data_packaging_type_path(@packaging_type), notice: "Packaging type created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Packaging Type"
  end

  def update
    @page_title = "Edit Packaging Type"

    if @packaging_type.update(packaging_type_params)
      redirect_to master_data_packaging_type_path(@packaging_type), notice: "Packaging type updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_packaging_type
    @packaging_type = PackagingType.find(params[:id])
  end

  def packaging_type_params
    params.require(:packaging_type).permit(:code, :name, :qty_per_box, :qty_per_pallet, :description, :active)
  end
end
