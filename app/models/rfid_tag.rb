class RfidTag < ApplicationRecord
  include TenantScoped

  STATUSES = %w[available bound inactive retired].freeze
  TAG_TYPES = %w[passive active handheld sticker hard_tag].freeze

  belongs_to :tenant
  has_many :vin_rfid_bindings, dependent: :restrict_with_error
  has_many :rfid_tag_lifecycle_logs, dependent: :restrict_with_error

  before_validation :sync_tag_fields

  validates :epc_code, presence: true, length: { maximum: 80 }, uniqueness: { scope: :tenant_id }
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :tag_type, inclusion: { in: TAG_TYPES }, allow_blank: true

  scope :ordered, -> { order(:epc_code) }

  def active?
    !%w[inactive retired].include?(status)
  end

  private

  def sync_tag_fields
    self.tag_code = epc_code if tag_code.blank?
    self.activated_at ||= bound_at if respond_to?(:bound_at) && bound_at.present?
  end
end
