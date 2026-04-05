class VehicleModel < ApplicationRecord
  include TenantScoped

  belongs_to :tenant

  has_many :vehicle_variants, dependent: :restrict_with_error
  has_many :vehicles, dependent: :restrict_with_error
  has_many :yard_rules, foreign_key: :model_id, dependent: :nullify

  before_validation :sync_name_fields
  before_validation :sync_active_and_status

  validates :model_code, presence: true, length: { maximum: 50 }, uniqueness: { scope: :tenant_id }
  validates :name, presence: true, length: { maximum: 120 }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { order(:model_code, :name) }

  def active?
    active
  end

  private

  def sync_name_fields
    self.name = display_name if name.blank? && display_name.present?
    self.display_name = name if display_name.blank? && name.present?
  end

  def sync_active_and_status
    self.active = true if active.nil?
    self.status = active ? "active" : "inactive"
  end
end
