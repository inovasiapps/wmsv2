# frozen_string_literal: true

class Vehicle < ApplicationRecord
  belongs_to :vehicle_model
  belongs_to :vehicle_variant
  belongs_to :vehicle_color
  belongs_to :source_line, class_name: "ProductionLine", optional: true
  belongs_to :current_status, class_name: "VehicleStatus"
  belongs_to :current_yard_slot, class_name: "YardSlot", optional: true

  has_many :vehicle_handovers, dependent: :restrict_with_error
  has_many :vin_rfid_bindings, dependent: :restrict_with_error
  has_many :rfid_tags, through: :vin_rfid_bindings
  has_many :vehicle_inbounds, dependent: :restrict_with_error
  has_many :vehicle_positionings, dependent: :restrict_with_error
  has_many :vehicle_movements, dependent: :restrict_with_error
  has_many :vehicle_status_logs, dependent: :restrict_with_error
  has_many :vehicle_hold_logs, dependent: :restrict_with_error
  has_many :vehicle_pdis, dependent: :restrict_with_error
  has_many :vehicle_damages, dependent: :restrict_with_error
  has_many :repair_requests, dependent: :restrict_with_error
  has_many :yard_stock_take_items, dependent: :restrict_with_error
  has_many :vehicle_maintenance_logs, dependent: :restrict_with_error
  has_many :outbound_order_items, dependent: :restrict_with_error
  has_many :gate_outs, dependent: :restrict_with_error
  has_many :bastk_items, dependent: :restrict_with_error
  has_many :carrier_invoice_items, dependent: :restrict_with_error

  before_validation :ensure_uuid

  validates :uuid, presence: true, uniqueness: true
  validates :vin, presence: true, uniqueness: true

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end
end
