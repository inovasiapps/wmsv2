# frozen_string_literal: true

class VehicleDamage < ApplicationRecord
  belongs_to :vehicle
  belongs_to :damage_type
  belongs_to :reported_by, class_name: "User", optional: true
  has_many :repair_requests, dependent: :restrict_with_error
end
