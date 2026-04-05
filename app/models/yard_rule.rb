class YardRule < ApplicationRecord
  include TenantScoped

  belongs_to :tenant
  belongs_to :yard
  belongs_to :yard_area, optional: true
  belongs_to :target_yard_zone, class_name: "YardZone", optional: true
  belongs_to :model, class_name: "VehicleModel", optional: true
  belongs_to :variant, class_name: "VehicleVariant", optional: true

  before_validation :sync_active_and_status

  validates :code, presence: true, length: { maximum: 40 }, uniqueness: { scope: :yard_id }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { includes(:yard, :target_yard_zone).order(priority: :asc, code: :asc) }

  def active?
    active
  end

  private

  def sync_active_and_status
    self.active = true if active.nil?
    self.status = active ? "active" : "inactive"
  end
end
