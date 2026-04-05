# frozen_string_literal: true

class VehicleMovement < ApplicationRecord
  belongs_to :vehicle
  belongs_to :source_slot, class_name: "YardSlot", optional: true
  belongs_to :destination_slot, class_name: "YardSlot"
  belongs_to :moved_by, class_name: "User", optional: true
end
