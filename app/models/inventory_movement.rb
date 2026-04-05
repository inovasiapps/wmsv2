# frozen_string_literal: true

class InventoryMovement < ApplicationRecord
  belongs_to :part
  belongs_to :inventory, optional: true
  belongs_to :source_warehouse, class_name: "Warehouse", optional: true
  belongs_to :source_location, class_name: "WarehouseLocation", optional: true
  belongs_to :destination_warehouse, class_name: "Warehouse", optional: true
  belongs_to :destination_location, class_name: "WarehouseLocation", optional: true
  belongs_to :performed_by, class_name: "User", optional: true

  before_validation :ensure_uuid

  validates :uuid, presence: true, uniqueness: true
  validates :movement_no, presence: true

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end
end
