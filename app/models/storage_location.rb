class StorageLocation < ApplicationRecord
  include TenantScoped

  LOCATION_TYPES = %w[unloading transit storage unpacking buffer rack staging pallet bin floor].freeze

  belongs_to :tenant
  belongs_to :warehouse
  belongs_to :warehouse_area, optional: true
  belongs_to :warehouse_zone, optional: true

  before_validation :sync_active_and_status

  validates :code, presence: true, length: { maximum: 50 }, uniqueness: { scope: :warehouse_id }
  validates :location_type, presence: true, inclusion: { in: LOCATION_TYPES }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { includes(:warehouse).order("warehouses.name ASC", :name, :code) }

  def active?
    active
  end

  private

  def sync_active_and_status
    self.active = true if active.nil?
    self.status = active ? "active" : "inactive"
    self.name = code if name.blank?
  end
end
