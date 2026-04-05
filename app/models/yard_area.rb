# frozen_string_literal: true

class YardArea < ApplicationRecord
  has_many :yard_zones, dependent: :restrict_with_error
  has_many :yard_slots, dependent: :restrict_with_error
  has_many :yard_rules, dependent: :restrict_with_error
  has_many :vehicle_handovers, foreign_key: :target_yard_area_id, dependent: :nullify
  has_many :vehicle_inbounds, foreign_key: :target_yard_area_id, dependent: :nullify
  has_many :yard_stock_takes, dependent: :restrict_with_error

  validates :code, :name, presence: true
end
