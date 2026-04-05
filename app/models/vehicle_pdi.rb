# frozen_string_literal: true

class VehiclePdi < ApplicationRecord
  belongs_to :vehicle
  belongs_to :inspection_template
  belongs_to :checked_by, class_name: "User", optional: true
  has_many :vehicle_pdi_items, dependent: :destroy
end
