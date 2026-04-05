# frozen_string_literal: true

class OutboundOrderItem < ApplicationRecord
  belongs_to :outbound_order
  belongs_to :vehicle
end
