# frozen_string_literal: true

class VehicleStatus < ApplicationRecord
  has_many :vehicles, foreign_key: :current_status_id, dependent: :restrict_with_error
  has_many :vehicle_status_logs_from, class_name: "VehicleStatusLog", foreign_key: :old_status_id, dependent: :nullify
  has_many :vehicle_status_logs_to, class_name: "VehicleStatusLog", foreign_key: :new_status_id, dependent: :nullify

  validates :code, :name, presence: true
end
