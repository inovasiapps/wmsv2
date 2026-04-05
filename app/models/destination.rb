# frozen_string_literal: true

class Destination < ApplicationRecord
  has_many :outbound_orders, dependent: :restrict_with_error

  validates :code, :name, :destination_type, presence: true
end
