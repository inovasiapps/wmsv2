class YardSlot < ApplicationRecord
  STATUSES = %w[active inactive blocked].freeze
  OCCUPANCY_STATUSES = %w[empty reserved occupied blocked].freeze

  belongs_to :yard_zone
  belongs_to :yard_area, optional: true
  has_many :vehicles, foreign_key: :current_yard_slot_id, dependent: :nullify
  has_many :vehicle_positionings, dependent: :restrict_with_error
  has_many :vehicle_movements_as_source, class_name: "VehicleMovement", foreign_key: :source_slot_id, dependent: :restrict_with_error
  has_many :vehicle_movements_as_destination, class_name: "VehicleMovement", foreign_key: :destination_slot_id, dependent: :restrict_with_error

  before_validation :sync_slot_code
  before_validation :sync_active_and_status

  validates :slot_code, presence: true, length: { maximum: 40 }, uniqueness: { scope: :yard_zone_id }
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :occupancy_status, presence: true, inclusion: { in: OCCUPANCY_STATUSES }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { includes(yard_zone: :yard).order("yards.name ASC", "yard_zones.name ASC", :row_no, :column_no, :slot_code, :code) }

  def active?
    active
  end

  private

  def sync_slot_code
    self.slot_code = code if slot_code.blank? && code.present?
    self.code = slot_code if code.blank? && slot_code.present?
    self.column_no = slot_no if column_no.blank? && slot_no.present?
    self.slot_no = column_no if slot_no.blank? && column_no.present?
  end

  def sync_active_and_status
    self.active = true if active.nil?
    self.status = active ? "active" : "inactive" if status.blank? || status != "blocked"
  end
end
