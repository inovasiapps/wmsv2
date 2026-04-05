# frozen_string_literal: true

class VehicleStatusLog < ApplicationRecord
  belongs_to :vehicle
  belongs_to :old_status, class_name: "VehicleStatus", optional: true
  belongs_to :new_status, class_name: "VehicleStatus", optional: true
  belongs_to :changed_by, class_name: "User", optional: true
end
