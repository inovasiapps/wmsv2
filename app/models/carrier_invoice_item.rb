# frozen_string_literal: true

class CarrierInvoiceItem < ApplicationRecord
  belongs_to :carrier_invoice_header
  belongs_to :vehicle
  belongs_to :outbound_order, optional: true
  belongs_to :dealer, optional: true
end
