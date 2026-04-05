# frozen_string_literal: true

class OutboundOrder < ApplicationRecord
  belongs_to :outbound_request, optional: true
  belongs_to :dealer, optional: true
  belongs_to :carrier, class_name: "CarCarrier", optional: true
  belongs_to :destination, optional: true
  belongs_to :created_by, class_name: "User", optional: true

  has_many :outbound_order_items, dependent: :destroy
  has_many :delivery_orders, dependent: :restrict_with_error
  has_many :actual_outbounds, dependent: :restrict_with_error
  has_many :gate_outs, dependent: :restrict_with_error
  has_many :bastk_batches, dependent: :restrict_with_error
  has_many :supplier_delivery_updates, dependent: :restrict_with_error
  has_many :carrier_confirmations, dependent: :restrict_with_error
  has_many :carrier_invoice_items, dependent: :restrict_with_error
end
