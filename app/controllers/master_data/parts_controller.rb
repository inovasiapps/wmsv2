# frozen_string_literal: true

class MasterData::PartsController < MasterData::BaseController
  before_action -> { authorize_module!("parts", action_name) }
  before_action :set_part, only: [:show, :edit, :update]
  before_action :set_reference_data, only: [:new, :create, :edit, :update]

  def index
    @page_title = "Master Part"
    @parts = Part.includes(:part_category, :uom, :packaging_type).order(:part_no, :part_name)
  end

  def show
    @page_title = "Part Detail"
  end

  def new
    @page_title = "Add Part"
    @part = Part.new(active: true, lot_required: false, serial_required: false)
  end

  def create
    @page_title = "Add Part"
    @part = Part.new(part_params)

    if @part.save
      redirect_to master_data_part_path(@part), notice: "Part created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Part"
  end

  def update
    @page_title = "Edit Part"

    if @part.update(part_params)
      redirect_to master_data_part_path(@part), notice: "Part updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_part
    @part = Part.find(params[:id])
  end

  def set_reference_data
    @part_categories = PartCategory.order(:name)
    @uoms = Uom.order(:name)
    @packaging_types = PackagingType.order(:name)
  end

  def part_params
    params.require(:part).permit(:uuid, :part_no, :part_name, :part_alias, :part_category_id, :uom_id, :packaging_type_id,
                                 :barcode, :qr_code, :lot_required, :serial_required, :shelf_life_days, :min_stock, :max_stock,
                                 :safety_stock, :active)
  end
end
