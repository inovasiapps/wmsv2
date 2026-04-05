# frozen_string_literal: true

class OutboundRequest < ApplicationRecord
  belongs_to :dealer, optional: true
  has_many :outbound_orders, dependent: :nullify
end
