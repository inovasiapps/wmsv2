# frozen_string_literal: true

class MasterData::DamageTypesController < MasterData::BaseController
  before_action -> { authorize_module!("damage_types", action_name) }
  before_action :set_damage_type, only: [:show, :edit, :update]

  def index
    @page_title = "Master Damage Type"
    @damage_types = DamageType.order(:severity_level, :code, :name)
  end

  def show
    @page_title = "Damage Type Detail"
  end

  def new
    @page_title = "Add Damage Type"
    @damage_type = DamageType.new(active: true)
  end

  def create
    @page_title = "Add Damage Type"
    @damage_type = DamageType.new(damage_type_params)

    if @damage_type.save
      redirect_to master_data_damage_type_path(@damage_type), notice: "Damage type created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit Damage Type"
  end

  def update
    @page_title = "Edit Damage Type"

    if @damage_type.update(damage_type_params)
      redirect_to master_data_damage_type_path(@damage_type), notice: "Damage type updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_damage_type
    @damage_type = DamageType.find(params[:id])
  end

  def damage_type_params
    params.require(:damage_type).permit(:code, :name, :severity_level, :severity_default, :active)
  end
end
