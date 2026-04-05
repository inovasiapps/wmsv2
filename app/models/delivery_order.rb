# frozen_string_literal: true

class DeliveryOrder < ApplicationRecord
  belongs_to :outbound_order
  belongs_to :printed_by, class_name: "User", optional: true
  has_many :supplier_delivery_updates, dependent: :restrict_with_error
end
