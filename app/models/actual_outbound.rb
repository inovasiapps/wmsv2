# frozen_string_literal: true

class ActualOutbound < ApplicationRecord
  belongs_to :outbound_order
  belongs_to :carrier, class_name: "CarCarrier", optional: true
  belongs_to :confirmed_by, class_name: "User", optional: true
  has_many :gate_outs, dependent: :nullify
end
