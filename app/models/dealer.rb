class Dealer < ApplicationRecord
  include TenantScoped

  belongs_to :tenant
  has_many :outbound_requests, dependent: :restrict_with_error
  has_many :outbound_orders, dependent: :restrict_with_error
  has_many :carrier_invoice_items, dependent: :restrict_with_error

  before_validation :ensure_uuid
  before_validation :sync_active_and_status

  validates :uuid, presence: true, uniqueness: true
  validates :dealer_code, presence: true, length: { maximum: 40 }, uniqueness: { scope: :tenant_id }
  validates :dealer_name, presence: true, length: { maximum: 120 }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { order(:dealer_code, :dealer_name) }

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
