class VehicleVariant < ApplicationRecord
  include TenantScoped

  belongs_to :tenant
  belongs_to :vehicle_model
  has_many :vehicles, dependent: :restrict_with_error
  has_many :yard_rules, foreign_key: :variant_id, dependent: :nullify

  before_validation :sync_active_and_status

  validates :variant_code, presence: true, length: { maximum: 50 }, uniqueness: { scope: :vehicle_model_id }
  validates :variant_name, presence: true, length: { maximum: 120 }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { includes(:vehicle_model).order("vehicle_models.model_code ASC", :variant_code) }

  def active?
    active
  end

  private

  def sync_active_and_status
    self.active = true if active.nil?
    self.status = active ? "active" : "inactive"
  end
end
