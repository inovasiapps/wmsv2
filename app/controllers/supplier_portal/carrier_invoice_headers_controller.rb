# frozen_string_literal: true

class SupplierPortal::CarrierInvoiceHeadersController < Transactions::CatalogController
  RESOURCE_CLASS = CarrierInvoiceHeader
  RESOURCE_LABEL = "Invoice Submission"
  PAGE_SUBTITLE = "Supplier Portal"
  PERMITTED_PARAMS = %i[invoice_no invoice_date carrier_id fssc_no status payment_status total_amount tax_base_amount vat_amount withholding_amount submitted_by_id approved_by approved_at].freeze
  INDEX_COLUMNS = [
    { label: "Invoice No", key: :invoice_no },
    { label: "Carrier", value: ->(record) { record.carrier&.name || "-" } },
    { label: "Invoice Date", value: ->(record) { record.invoice_date&.strftime("%d %b %Y") || "-" } },
    { label: "Total", value: ->(record) { record.total_amount } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :invoice_no, type: :text },
    { key: :invoice_date, type: :date },
    { key: :carrier_id, label: "Carrier", type: :select, collection: -> { CarCarrier.order(:name).pluck(:name, :id) }, prompt: "Select carrier" },
    { key: :fssc_no, type: :text },
    { key: :status, type: :select, collection: [["Draft", "draft"], ["Submitted", "submitted"], ["Approved", "approved"], ["Rejected", "rejected"]], prompt: "Select status" },
    { key: :payment_status, type: :select, collection: [["Submitted", "submitted"], ["Verified", "verified"], ["Approved", "approved"], ["Paid", "paid"]], prompt: "Select payment status" },
    { key: :total_amount, type: :number, step: "0.01" },
    { key: :tax_base_amount, type: :number, step: "0.01" },
    { key: :vat_amount, type: :number, step: "0.01" },
    { key: :withholding_amount, type: :number, step: "0.01" },
    { key: :submitted_by_id, label: "Submitted By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :approved_at, type: :datetime_local }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { invoice_date: Date.current, status: "draft", payment_status: "submitted", submitted_by_id: current_user&.id, total_amount: 0, tax_base_amount: 0, vat_amount: 0, withholding_amount: 0 }
  }
end
