# frozen_string_literal: true

class WarehouseLocation < ApplicationRecord
  belongs_to :warehouse
  belongs_to :warehouse_area, optional: true
  belongs_to :warehouse_zone, optional: true

  has_many :putaway_items, foreign_key: :destination_location_id, dependent: :restrict_with_error
  has_many :inventories, foreign_key: :location_id, dependent: :restrict_with_error
  has_many :inventory_movements_as_source, class_name: "InventoryMovement", foreign_key: :source_location_id, dependent: :restrict_with_error
  has_many :inventory_movements_as_destination, class_name: "InventoryMovement", foreign_key: :destination_location_id, dependent: :restrict_with_error
  has_many :transfer_items_as_source, class_name: "TransferItem", foreign_key: :source_location_id, dependent: :restrict_with_error
  has_many :transfer_items_as_destination, class_name: "TransferItem", foreign_key: :destination_location_id, dependent: :restrict_with_error
  has_many :picking_list_items, foreign_key: :source_location_id, dependent: :restrict_with_error
  has_many :issue_items, foreign_key: :source_location_id, dependent: :restrict_with_error
  has_many :production_return_items, foreign_key: :destination_location_id, dependent: :restrict_with_error

  validates :code, presence: true
end
