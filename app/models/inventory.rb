# frozen_string_literal: true

class Inventory < ApplicationRecord
  belongs_to :part
  belongs_to :warehouse
  belongs_to :warehouse_area, optional: true
  belongs_to :warehouse_zone, optional: true
  belongs_to :location, class_name: "WarehouseLocation"
  belongs_to :inventory_status

  has_many :inventory_lots, dependent: :destroy
  has_many :inventory_movements, dependent: :nullify
  has_many :stock_adjustment_items, dependent: :restrict_with_error
  has_many :cycle_count_items, dependent: :restrict_with_error
  has_many :stock_opname_items, dependent: :restrict_with_error
end
