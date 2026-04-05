# frozen_string_literal: true

class SupplierPortal::OemInvoiceStatusLogsController < Transactions::CatalogController
  RESOURCE_CLASS = OemInvoiceStatusLog
  RESOURCE_LABEL = "Invoice Status"
  PAGE_SUBTITLE = "Supplier Portal"
  PERMITTED_PARAMS = %i[carrier_invoice_header_id changed_at changed_by_id fssc_no old_status new_status status status_code].freeze
  INDEX_COLUMNS = [
    { label: "Invoice No", value: ->(record) { record.carrier_invoice_header&.invoice_no || "-" } },
    { label: "FSSC No", key: :fssc_no },
    { label: "Old Status", key: :old_status },
    { label: "New Status", key: :new_status },
    { label: "Changed At", value: ->(record) { record.changed_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :carrier_invoice_header_id, label: "Invoice", type: :select, collection: -> { CarrierInvoiceHeader.order(:invoice_no).pluck(:invoice_no, :id) }, prompt: "Select invoice" },
    { key: :changed_at, type: :datetime_local },
    { key: :changed_by_id, label: "Changed By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :fssc_no, type: :text },
    { key: :old_status, type: :text },
    { key: :new_status, type: :text },
    { key: :status, type: :text },
    { key: :status_code, type: :text }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { changed_at: Time.current, changed_by_id: current_user&.id }
  }
end
