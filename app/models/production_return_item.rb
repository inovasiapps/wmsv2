# frozen_string_literal: true

class ProductionReturnItem < ApplicationRecord
  belongs_to :production_return
  belongs_to :part
  belongs_to :destination_location, class_name: "WarehouseLocation", optional: true
  has_many :cripple_products, dependent: :nullify
end
