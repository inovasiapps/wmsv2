class Carrier < ApplicationRecord
  include TenantScoped

  CARRIER_TYPES = %w[car_carrier towing].freeze

  belongs_to :tenant
  has_many :rfid_tags, dependent: :nullify

  before_validation :ensure_uuid
  before_validation :sync_active_and_status

  validates :uuid, presence: true, uniqueness: true
  validates :carrier_code, presence: true, length: { maximum: 40 }, uniqueness: { scope: :tenant_id }
  validates :carrier_name, presence: true, length: { maximum: 120 }
  validates :carrier_type, presence: true, inclusion: { in: CARRIER_TYPES }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { order(:carrier_code, :carrier_name) }

  def active?
    active
  end

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end

  def sync_active_and_status
    self.active = true if active.nil?
    self.status = active ? "active" : "inactive"
  end
end
