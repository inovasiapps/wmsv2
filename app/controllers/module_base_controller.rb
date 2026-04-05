class ModuleBaseController < ApplicationController
  before_action :authenticate_user!

  layout "application"

  protected

  def authorize_module!(resource_name = nil, action = nil)
    return if current_user&.admin?
    return if current_user&.role_named?("Super Admin")
    return if current_user&.role_named?("Administrator")

    authorize_resource(resource_name || controller_name, action || action_name)
  end
end
