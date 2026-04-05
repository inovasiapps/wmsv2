class User < ApplicationRecord
  devise :database_authenticatable, :recoverable, :rememberable, :validatable, :trackable

  ROLES = %w[owner admin manager staff].freeze
  USER_TYPES = %w[internal supplier inspector admin].freeze
  STATUSES = %w[active inactive locked].freeze

  belongs_to :tenant, optional: true

  has_many :user_roles, dependent: :destroy
  has_many :roles, through: :user_roles

  validates :role, presence: true, inclusion: { in: ROLES }
  validates :uuid, presence: true, uniqueness: true
  validates :user_type, presence: true, inclusion: { in: USER_TYPES }
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :active, inclusion: { in: [true, false] }
  scope :active, -> { where(status: "active") }
  scope :inactive, -> { where(status: "inactive") }
  scope :for_tenant, ->(tenant) { where(tenant: tenant) }
  scope :with_role_name, ->(name) { joins(:roles).where(roles: { name: name }).distinct }

  before_validation :assign_default_company
  before_validation :assign_default_account_attributes
  before_validation :sync_dictionary_fields

  def can_access?(resource, action)
    return false if resource.blank? || action.blank?

    normalized_action = action.to_s
    normalized_action = "update" if normalized_action == "edit"
    normalized_action = "create" if normalized_action == "new"
    normalized_action = "destroy" if normalized_action == "bulk_destroy"

    return false unless RoleAccess::ACTIONS.include?(normalized_action)

    roles.joins(:role_accesses)
         .where(role_accesses: { resource: resource.to_s })
         .where("role_accesses.can_#{normalized_action} = ?", true)
         .exists?
  end

  def role_named?(name)
    roles.exists?(name: name)
  end

  def tenant_name
    tenant&.name || Tenant.default_company!.name
  end
  def active?
    active
  end

  def inactive?
    !active
  end

  def owner?
    role == "owner"
  end

  def admin?
    role == "admin"
  end

  def manager?
    role == "manager"
  end

  def staff?
    role == "staff"
  end

  def timezone
    tenant&.timezone || Tenant.default_company!.timezone || "Asia/Jakarta"
  end

  private

  def assign_default_company
    self.tenant ||= Tenant.default_company!
    self.company_id ||= tenant_id
  end

  def assign_default_account_attributes
    self.role ||= "staff"
    self.user_type ||= "internal"
    self.status ||= "active"
    self.active = true if active.nil?
    self.uuid ||= SecureRandom.uuid
  end

  def sync_dictionary_fields
    self.active = (status != "inactive") if active.nil? && status.present?
    self.status = active ? "active" : "inactive" if status.blank?
  end
end
