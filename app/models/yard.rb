class Yard < ApplicationRecord
  include TenantScoped

  belongs_to :tenant
  belongs_to :warehouse, optional: true

  has_many :yard_zones, dependent: :restrict_with_error
  has_many :yard_slots, through: :yard_zones
  has_many :yard_rules, dependent: :restrict_with_error

  before_validation :sync_active_and_status

  validates :code, presence: true, length: { maximum: 40 }, uniqueness: { scope: :tenant_id }
  validates :name, presence: true, length: { maximum: 120 }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { includes(:warehouse).order(:name, :code) }

  def active?
    active
  end

  private

  def sync_active_and_status
    self.active = true if active.nil?
    self.status = active ? "active" : "inactive"
  end
end
