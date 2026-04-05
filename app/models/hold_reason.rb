# frozen_string_literal: true

class HoldReason < ApplicationRecord
  has_many :vehicle_hold_logs, dependent: :restrict_with_error

  validates :code, :name, presence: true
end
