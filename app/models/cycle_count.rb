# frozen_string_literal: true

class CycleCount < ApplicationRecord
  belongs_to :warehouse
  belongs_to :created_by, class_name: "User"
  has_many :cycle_count_items, dependent: :destroy
end
