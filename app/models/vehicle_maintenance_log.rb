# frozen_string_literal: true

class VehicleMaintenanceLog < ApplicationRecord
  belongs_to :vehicle
  belongs_to :performed_by, class_name: "User", optional: true
end
