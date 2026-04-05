# frozen_string_literal: true

class RepairRequest < ApplicationRecord
  belongs_to :vehicle_damage
  belongs_to :vehicle
  belongs_to :requested_by, class_name: "User", optional: true
  has_many :repair_actions, dependent: :destroy
end
