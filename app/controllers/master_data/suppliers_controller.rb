# frozen_string_literal: true

class MasterData::SuppliersController < MasterData::BaseController
  before_action -> { authorize_module!("suppliers", action_name) }
  before_action :set_supplier, only: [:show, :edit, :update]

  def index
    @page_title = "Master Supplier"
    @suppliers = Supplier.order(:code, :name)
  end

  def show
    @page_title = "Supplier Detail"
  end

  def new
    @page_title = "Add Supplier"
    @supplier = Supplier.new(active: true)
  end

  def create
    @page_title = "Add Supplier"
    @supplier = Supplier.new(supplier_params)

    if @supplier.save
      redirect_to master_data_supplier_path(@supplier), notice: "Supplier created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Supplier"
  end

  def update
    @page_title = "Edit Supplier"

    if @supplier.update(supplier_params)
      redirect_to master_data_supplier_path(@supplier), notice: "Supplier updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_supplier
    @supplier = Supplier.find(params[:id])
  end

  def supplier_params
    params.require(:supplier).permit(:uuid, :code, :name, :supplier_type, :address, :contact_person, :phone, :email, :tax_no, :active)
  end
end
