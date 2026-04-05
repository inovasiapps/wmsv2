# frozen_string_literal: true

class ReasonCode < ApplicationRecord
  has_many :transfers, dependent: :restrict_with_error
  has_many :stock_adjustments, dependent: :restrict_with_error
  has_many :cripple_products, dependent: :restrict_with_error

  validates :code, :name, presence: true
end
