# frozen_string_literal: true

class CycleCountItem < ApplicationRecord
  belongs_to :cycle_count
  belongs_to :inventory
  belongs_to :counted_by, class_name: "User", optional: true
end
