# frozen_string_literal: true

class Tenant < ApplicationRecord
  has_many :users, dependent: :restrict_with_error
  has_one :tenant_setting, dependent: :destroy
  has_one :company_profile, class_name: "TenantSetting", dependent: :destroy
  has_many :warehouses, dependent: :restrict_with_error
  has_many :storage_locations, dependent: :restrict_with_error
  has_many :yards, dependent: :restrict_with_error
  has_many :yard_rules, dependent: :restrict_with_error
  has_many :dealers, dependent: :restrict_with_error
  has_many :carriers, dependent: :restrict_with_error
  has_many :vehicle_models, dependent: :restrict_with_error
  has_many :vehicle_variants, dependent: :restrict_with_error
  has_many :rfid_tags, dependent: :restrict_with_error
  has_many :suppliers, dependent: :restrict_with_error
  has_many :receipts, through: :warehouses
  has_many :putaways, through: :warehouses
  has_many :outbound_orders, through: :dealers

  DEFAULT_CODE = "DEFAULT".freeze
  DEFAULT_NAME = "Main Company".freeze
  DEFAULT_TIMEZONE = "Jakarta".freeze

  validates :name, presence: true, length: { maximum: 120 }
  validates :code, presence: true, length: { maximum: 40 }, uniqueness: true
  validates :timezone, presence: true, inclusion: { in: ActiveSupport::TimeZone.all.map(&:name) }
  validates :status, presence: true, inclusion: { in: %w[active suspended] }

  scope :active, -> { where(status: "active") }

  before_validation :set_default_timezone, on: :create
  before_validation :normalize_code

  def active?
    status == "active"
  end

  def setting
    tenant_setting || build_tenant_setting
  end

  def company_profile_record
    company_profile || build_company_profile
  end

  def ensure_company_profile!
    profile = company_profile || build_company_profile
    profile.initialize_defaults if profile.respond_to?(:initialize_defaults)
    profile.save! if profile.new_record?
    profile
  end

  def users_count
    users.count
  end

  def self.default_company!
    find_or_create_by!(code: DEFAULT_CODE) do |tenant|
      tenant.name = DEFAULT_NAME
      tenant.status = "active"
      tenant.timezone = DEFAULT_TIMEZONE
    end
  end

  private

  def set_default_timezone
    self.timezone ||= DEFAULT_TIMEZONE
  end

  def normalize_code
    self.code = code.to_s.parameterize(separator: "_").upcase if code.present?
  end
end
