# frozen_string_literal: true

class VehicleHoldLog < ApplicationRecord
  belongs_to :vehicle
  belongs_to :hold_reason
  belongs_to :hold_by, class_name: "User", optional: true
  belongs_to :released_by, class_name: "User", optional: true
end
