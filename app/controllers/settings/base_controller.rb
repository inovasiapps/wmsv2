class Settings::BaseController < ApplicationController
  before_action :authenticate_user!

  layout "application"

  protected

  def authorize_resource(resource_name = nil, action = nil)
    resource_name ||= controller_name
    action ||= action_name

    return if current_user.can_access?(resource_name, action)

    redirect_to root_path, alert: "Access denied."
  end

  def page_param
    params[:page]&.to_i || 1
  end

  def per_page_param
    params[:per_page]&.to_i || 20
  end

  def search_query
    params[:search]&.strip
  end

  def current_tenant
    current_user&.tenant || Tenant.default_company!
  end

  private

  def check_access!
    return if current_user.can_access?(controller_name, action_name)

    respond_to do |format|
      format.html do
        redirect_to root_path,
                    alert: "Access denied. You don't have permission to #{action_name} #{controller_name}."
      end
      format.json { render json: { error: "Access denied" }, status: :forbidden }
    end
  end
end
