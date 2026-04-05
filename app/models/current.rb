# frozen_string_literal: true

class Current < ActiveSupport::CurrentAttributes
  attribute :user, :tenant, :ip_address, :user_agent

  def self.set_tenant(tenant_obj)
    self.tenant = tenant_obj
  end

  def self.authenticated?
    user.present?
  end

  def self.tenant_context?
    tenant.present?
  end

  def self.user_id
    user&.id
  end

  def self.tenant_id
    tenant&.id
  end

  def self.scope_tenant(model_class)
    raise "No tenant context available" unless tenant.present?

    model_class.where(tenant: tenant)
  end

  def self.timezone
    tenant&.timezone || "Asia/Jakarta"
  end

  def self.current_date
    Time.current.in_time_zone(timezone).to_date
  end

  def self.current_time
    Time.current.in_time_zone(timezone)
  end
end
