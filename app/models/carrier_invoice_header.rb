# frozen_string_literal: true

class CarrierInvoiceHeader < ApplicationRecord
  belongs_to :carrier, class_name: "CarCarrier"
  belongs_to :submitted_by, class_name: "User", optional: true
  has_many :carrier_invoice_items, dependent: :destroy
  has_many :invoice_approval_logs, dependent: :destroy
  has_many :oem_invoice_status_logs, dependent: :destroy
  has_many :fssc_status_syncs, dependent: :destroy
  has_many :fssc_status_jobs, dependent: :destroy
end
