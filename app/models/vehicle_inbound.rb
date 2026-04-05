# frozen_string_literal: true

class VehicleInbound < ApplicationRecord
  belongs_to :vehicle
  belongs_to :target_yard_area, class_name: "YardArea"
  belongs_to :verified_by, class_name: "User", optional: true
end
