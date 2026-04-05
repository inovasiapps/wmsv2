class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  layout :layout_by_resource

  before_action :set_locale
  before_action :set_current_context

  rescue_from CanCan::AccessDenied do
    redirect_to root_path, alert: "Access denied."
  end

  rescue_from ActiveRecord::RecordNotFound do
    redirect_to root_path, alert: "Record not found."
  end

  def default_url_options
    { locale: I18n.locale }
  end

  private

  def layout_by_resource
    devise_controller? ? "authentication" : "application"
  end

  def set_locale
    requested = params[:locale] || session[:locale]
    locale = normalize_locale(requested) || I18n.default_locale

    I18n.locale = locale
    session[:locale] = locale
  end

  def set_current_context
    return unless user_signed_in?

    Current.user = current_user
    Current.set_tenant(current_user.tenant || Tenant.default_company!)
    Current.ip_address = request.remote_ip
    Current.user_agent = request.user_agent
  end

  def normalize_locale(value)
    return nil if value.nil?

    normalized = value.to_s
    return nil if normalized.empty?

    normalized = "id" if normalized == "in"
    return normalized.to_sym if I18n.available_locales.map(&:to_s).include?(normalized)

    nil
  end

  def current_tenant
    Current.tenant
  end

  def ensure_tenant_context
    Current.set_tenant(Tenant.default_company!) if Current.tenant.blank?
    return if Current.tenant.present?

    redirect_to root_path, alert: "Tenant context not available."
  end

  def authorize_resource(resource_name = nil, action = nil)
    resource_name ||= controller_name
    action ||= action_name

    return if current_user.can_access?(resource_name, action)

    redirect_to root_path, alert: "Access denied."
  end
end
