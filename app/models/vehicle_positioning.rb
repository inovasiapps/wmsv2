# frozen_string_literal: true

class VehiclePositioning < ApplicationRecord
  belongs_to :vehicle
  belongs_to :yard_slot
  belongs_to :positioned_by, class_name: "User", optional: true
end
