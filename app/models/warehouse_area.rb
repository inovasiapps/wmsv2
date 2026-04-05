# frozen_string_literal: true

class WarehouseArea < ApplicationRecord
  belongs_to :warehouse

  has_many :warehouse_zones, dependent: :restrict_with_error
  has_many :warehouse_locations, dependent: :restrict_with_error
  has_many :inventories, dependent: :restrict_with_error

  validates :code, :name, :area_type, presence: true
end
