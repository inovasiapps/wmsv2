# frozen_string_literal: true

class OemInvoiceStatusLog < ApplicationRecord
  belongs_to :carrier_invoice_header
  belongs_to :changed_by, class_name: "User", optional: true
end
