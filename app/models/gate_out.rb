# frozen_string_literal: true

class GateOut < ApplicationRecord
  belongs_to :vehicle
  belongs_to :outbound_order, optional: true
  belongs_to :actual_outbound, optional: true
  belongs_to :verified_by, class_name: "User", optional: true
end
