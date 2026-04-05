# frozen_string_literal: true

class MasterData::UomsController < MasterData::BaseController
  before_action -> { authorize_module!("uoms", action_name) }
  before_action :set_uom, only: [:show, :edit, :update]

  def index
    @page_title = "Master UOM"
    @uoms = Uom.order(:code, :name)
  end

  def show
    @page_title = "UOM Detail"
  end

  def new
    @page_title = "Add UOM"
    @uom = Uom.new(active: true)
  end

  def create
    @page_title = "Add UOM"
    @uom = Uom.new(uom_params)

    if @uom.save
      redirect_to master_data_uom_path(@uom), notice: "UOM created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit UOM"
  end

  def update
    @page_title = "Edit UOM"

    if @uom.update(uom_params)
      redirect_to master_data_uom_path(@uom), notice: "UOM updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_uom
    @uom = Uom.find(params[:id])
  end

  def uom_params
    params.require(:uom).permit(:code, :name, :description, :active)
  end
end
