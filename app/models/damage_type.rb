# frozen_string_literal: true

class DamageType < ApplicationRecord
  has_many :vehicle_damages, dependent: :restrict_with_error

  validates :code, :name, presence: true
end
