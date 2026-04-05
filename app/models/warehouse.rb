class Warehouse < ApplicationRecord
  include TenantScoped

  WAREHOUSE_TYPES = %w[internal external transit buffer unpacking].freeze

  belongs_to :tenant

  has_many :storage_locations, dependent: :restrict_with_error
  has_many :yards, dependent: :restrict_with_error
  has_many :warehouse_areas, dependent: :restrict_with_error
  has_many :warehouse_zones, dependent: :restrict_with_error
  has_many :warehouse_locations, dependent: :restrict_with_error
  has_many :receipts, dependent: :restrict_with_error
  has_many :putaways, dependent: :restrict_with_error
  has_many :inventories, dependent: :restrict_with_error
  has_many :transfers_as_source, class_name: "Transfer", foreign_key: :source_warehouse_id, dependent: :restrict_with_error
  has_many :transfers_as_destination, class_name: "Transfer", foreign_key: :destination_warehouse_id, dependent: :restrict_with_error
  has_many :stock_adjustments, dependent: :restrict_with_error
  has_many :cycle_counts, dependent: :restrict_with_error
  has_many :stock_opnames, dependent: :restrict_with_error
  has_many :picking_lists, dependent: :restrict_with_error

  before_validation :ensure_uuid
  before_validation :sync_active_and_status

  validates :uuid, presence: true, uniqueness: true
  validates :code, presence: true, length: { maximum: 40 }, uniqueness: { scope: :tenant_id }
  validates :name, presence: true, length: { maximum: 120 }
  validates :warehouse_type, presence: true, inclusion: { in: WAREHOUSE_TYPES }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { order(:name, :code) }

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
