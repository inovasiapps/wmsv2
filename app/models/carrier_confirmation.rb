# frozen_string_literal: true

class CarrierConfirmation < ApplicationRecord
  belongs_to :outbound_order
  belongs_to :carrier, class_name: "CarCarrier"
end
