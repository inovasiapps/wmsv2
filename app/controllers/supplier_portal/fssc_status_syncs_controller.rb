# frozen_string_literal: true

class SupplierPortal::FsscStatusSyncsController < Transactions::CatalogController
  RESOURCE_CLASS = FsscStatusSync
  RESOURCE_LABEL = "FSSC Sync Status"
  PAGE_SUBTITLE = "Supplier Portal"
  PERMITTED_PARAMS = %i[carrier_invoice_header_id sync_status synced_at request_payload response_payload].freeze
  INDEX_COLUMNS = [
    { label: "Invoice No", value: ->(record) { record.carrier_invoice_header&.invoice_no || "-" } },
    { label: "Sync Status", value: ->(record) { record.sync_status.to_s.humanize } },
    { label: "Synced At", value: ->(record) { record.synced_at&.strftime("%d %b %Y %H:%M") || "-" } },
    { label: "Created At", value: ->(record) { record.created_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :carrier_invoice_header_id, label: "Invoice", type: :select, collection: -> { CarrierInvoiceHeader.order(:invoice_no).pluck(:invoice_no, :id) }, prompt: "Select invoice" },
    { key: :sync_status, type: :select, collection: [["Queued", "queued"], ["Processing", "processing"], ["Success", "success"], ["Failed", "failed"]], prompt: "Select status" },
    { key: :synced_at, type: :datetime_local },
    { key: :request_payload, type: :textarea, label: "Request Payload" },
    { key: :response_payload, type: :textarea, label: "Response Payload" }
  ].freeze
  DEFAULT_ATTRIBUTES = { sync_status: "queued" }.freeze
end
