# frozen_string_literal: true

module TenantScoped
  extend ActiveSupport::Concern

  included do
    # Add tenant_id as a required field
    validates :tenant, presence: true
    
    # Add default scope to filter by current tenant
    # Note: We use class methods instead of default_scope to avoid hidden bugs
    scope :for_tenant, ->(tenant) { where(tenant: tenant) }
    scope :by_current_tenant, -> { Current.tenant ? where(tenant: Current.tenant) : none }
    
    # Callbacks to ensure tenant consistency
    before_validation :set_tenant_from_current
    before_destroy :check_tenant_context
  end

  class_methods do
    # Get records scoped to current tenant
    def current
      return none unless Current.tenant
      for_tenant(Current.tenant)
    end

    # Find by ID with tenant validation
    def find_by_current_tenant(id)
      return none unless Current.tenant
      for_tenant(Current.tenant).find(id)
    rescue ActiveRecord::RecordNotFound
      raise ActiveRecord::RecordNotFound, "Record not found in current tenant context"
    end

    # Find by ID with tenant validation (returns nil if not found)
    def find_by_current_tenant_or_nil(id)
      return nil unless Current.tenant
      for_tenant(Current.tenant).find_by(id: id)
    end

    # Create record in current tenant context
    def create_in_current_tenant(attributes = {})
      return nil unless Current.tenant
      create(attributes.merge(tenant: Current.tenant))
    end

    # Create record in current tenant context (raises if invalid)
    def create_in_current_tenant!(attributes = {})
      return nil unless Current.tenant
      create!(attributes.merge(tenant: Current.tenant))
    end

    # Build record in current tenant context
    def build_in_current_tenant(attributes = {})
      return nil unless Current.tenant
      new(attributes.merge(tenant: Current.tenant))
    end
  end

  # Check if record belongs to current tenant
  def belongs_to_current_tenant?
    Current.tenant.present? && tenant == Current.tenant
  end

  # Ensure record can be accessed in current tenant context
  def accessible_in_current_tenant?
    belongs_to_current_tenant?
  end

  # Update record only if in current tenant context
  def update_in_current_tenant(attributes)
    return false unless accessible_in_current_tenant?

    update(attributes)
  end

  # Update record only if in current tenant context (raises if invalid)
  def update_in_current_tenant!(attributes)
    return false unless accessible_in_current_tenant?

    update!(attributes)
  end

  # Destroy record only if in current tenant context
  def destroy_in_current_tenant
    return false unless accessible_in_current_tenant?

    destroy
  end

  # Destroy record only if in current tenant context (raises if cannot)
  def destroy_in_current_tenant!
    return false unless accessible_in_current_tenant?

    destroy!
  end

  private

  # Set tenant from Current context if not set
  def set_tenant_from_current
    self.tenant = Current.tenant if tenant.blank? && Current.tenant.present?
  end

  # Prevent destroying records outside current tenant context
  def check_tenant_context
    return unless Current.tenant
    return if tenant == Current.tenant

    errors.add(:base, "Cannot delete record outside current tenant context")
    throw :abort
  end
end
