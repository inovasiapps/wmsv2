# frozen_string_literal: true

class VehiclePdiItem < ApplicationRecord
  belongs_to :vehicle_pdi
  belongs_to :inspection_template_item
end
