# frozen_string_literal: true

class WarehouseZone < ApplicationRecord
  belongs_to :warehouse
  belongs_to :warehouse_area, optional: true

  has_many :warehouse_locations, dependent: :restrict_with_error
  has_many :inventories, dependent: :restrict_with_error

  validates :code, :name, presence: true
end
