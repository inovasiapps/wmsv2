# frozen_string_literal: true

class CarCarrier < ApplicationRecord
  belongs_to :supplier, optional: true

  has_many :outbound_orders, foreign_key: :carrier_id, dependent: :restrict_with_error
  has_many :actual_outbounds, foreign_key: :carrier_id, dependent: :restrict_with_error
  has_many :supplier_delivery_updates, foreign_key: :carrier_id, dependent: :restrict_with_error
  has_many :carrier_confirmations, foreign_key: :carrier_id, dependent: :restrict_with_error
  has_many :carrier_invoice_headers, foreign_key: :carrier_id, dependent: :restrict_with_error

  validates :code, :name, presence: true
end
