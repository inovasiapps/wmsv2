class Users::RegistrationsController < Devise::RegistrationsController
  SETTINGS_MENU_DEFINITIONS = [
    ["User Directory", "/settings/users", "ti ti-users", "users"],
    ["Access Roles", "/settings/roles", "ti ti-shield-lock", "roles"],
    ["Navigation Management", "/settings/menus", "ti ti-list", "menus"]
  ].freeze

  def new
    build_resource
    set_minimum_password_length
    respond_with resource
  end

  def create
    self.resource = build_resource(sign_up_params)
    resource.role = "admin"
    resource.status = "active"
    resource.active = true
    resource.user_type = "admin"
    resource.tenant = Tenant.default_company!

    ActiveRecord::Base.transaction do
      admin_role = ensure_registration_foundation!

      unless resource.save
        raise ActiveRecord::Rollback
      end

      UserRole.find_or_create_by!(user: resource, role: admin_role)
    end

    if resource.persisted?
      set_flash_message! :notice, :signed_up
      sign_up(resource_name, resource)
      respond_with resource, location: after_sign_up_path_for(resource)
    else
      clean_up_passwords resource
      set_minimum_password_length
      render :new, status: :unprocessable_entity
    end
  end

  protected

  def after_sign_up_path_for(_resource)
    settings_users_path
  end

  private

  def sign_up_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end

  def ensure_registration_foundation!
    administrator_role = Role.find_or_initialize_by(code: "administrator")
    administrator_role.name = "Administrator"
    administrator_role.description = "Administrative access to the active administration modules"
    administrator_role.status = 1 if administrator_role.respond_to?(:status=)
    administrator_role.is_system = true if administrator_role.respond_to?(:is_system=)
    administrator_role.save!

    settings_menu = Menu.find_or_initialize_by(name: "Settings", parent_id: nil)
    settings_menu.icon = "ti ti-settings"
    settings_menu.path = nil
    settings_menu.position = 1
    settings_menu.status = 1
    settings_menu.save!

    RoleMenuAccess.find_or_create_by!(role: administrator_role, menu: settings_menu).update!(visible: true)

    SETTINGS_MENU_DEFINITIONS.each_with_index do |(label, path, icon, resource_name), index|
      menu = settings_menu.children.find_or_initialize_by(path: path)
      menu.name = label
      menu.icon = icon
      menu.position = index + 1
      menu.status = 1
      menu.save!

      RoleMenuAccess.find_or_create_by!(role: administrator_role, menu: menu).update!(visible: true)

      access = RoleAccess.find_or_create_by!(role: administrator_role, resource: resource_name)
      RoleAccess::ACTIONS.each do |action|
        access.update!("can_#{action}" => true)
      end
    end

    administrator_role
  end
end
