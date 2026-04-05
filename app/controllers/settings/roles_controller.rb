class Settings::RolesController < Settings::BaseController
  before_action :check_access!, only: [:index, :show, :new, :create, :edit, :update, :destroy, :bulk_destroy]
  before_action :set_role, only: [:show, :edit, :update, :destroy]

  def index
    @roles = Role.includes(:users).order(:name)
  end

  def show
    load_access_matrix
    @access_map = @role.role_accesses.index_by(&:resource)
  end

  def new
    @role = Role.new
  end

  def create
    @role = Role.new(role_params)
    if @role.save
      redirect_to settings_role_path(@role), notice: "Role created."
    else
      flash.now[:alert] = @role.errors.full_messages.join(", ")
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    load_access_matrix
    @access_map = @role.role_accesses.index_by(&:resource)
  end

  def update
    load_access_matrix
    @access_map = @role.role_accesses.index_by(&:resource)
    if @role.update(role_params)
      update_role_accesses(@role)
      redirect_to settings_role_path(@role), notice: "Role updated."
    else
      flash.now[:alert] = @role.errors.full_messages.join(", ")
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @role.destroy
      redirect_to settings_roles_path, notice: "Role deleted."
    else
      redirect_to settings_roles_path, alert: @role.errors.full_messages.join(", ")
    end
  end

  def bulk_destroy
    ids = Array(params[:role_ids]).map(&:to_i).uniq
    if ids.empty?
      redirect_to settings_roles_path, alert: "No roles selected."
      return
    end

    Rails.logger.info("[Roles] bulk_destroy ids=#{ids.inspect}")
    roles = Role.where(id: ids)
    if roles.destroy_all
      redirect_to settings_roles_path, notice: "Selected roles deleted."
    else
      redirect_to settings_roles_path, alert: "Failed to delete some roles."
    end
  end

  private

  def set_role
    @role = Role.find(params[:id])
  end

  def role_params
    params.require(:role).permit(:name, :code, :description, :active)
  end

  def load_access_matrix
    @access_actions = %w[index show create update destroy]
    menu_resources = Menu.access_resources
    role_resources = RoleAccess.distinct.pluck(:resource)
    @access_resources = (menu_resources + role_resources).compact.uniq.sort
    @menu_sections = Menu.roots.ordered.includes(:children)
  end

  def update_role_accesses(role)
    access_params = params.dig(:role, :role_accesses) || {}
    menu_params = params.dig(:role, :role_menu_accesses) || {}
    resources = if @access_resources.present?
                  @access_resources
                else
                  access_params.keys
                end

    resources.each do |resource|
      flags = access_params[resource] || {}
      access = role.role_accesses.find_or_initialize_by(resource: resource)
      RoleAccess::ACTIONS.each do |action|
        access.public_send("can_#{action}=", flags[action].to_s == "1")
      end
      access.save!
    end

    # If some resources were removed from UI, clear their flags
    (role.role_accesses.pluck(:resource) - resources).each do |resource|
      access = role.role_accesses.find_by(resource: resource)
      next unless access

      RoleAccess::ACTIONS.each do |action|
        access.public_send("can_#{action}=", false)
      end
      access.save!
    end

    menu_ids = Menu.pluck(:id)
    menu_ids.each do |menu_id|
      visible = menu_params[menu_id.to_s].to_s == "1"
      access = role.role_menu_accesses.find_or_initialize_by(menu_id: menu_id)
      access.visible = visible
      access.save!
    end
  end
end
