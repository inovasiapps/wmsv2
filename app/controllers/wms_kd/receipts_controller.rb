# frozen_string_literal: true

class WmsKd::ReceiptsController < Transactions::CatalogController
  RESOURCE_CLASS = Receipt
  RESOURCE_LABEL = "Receipt"
  PAGE_SUBTITLE = "WMS KD / Inbound"
  PERMITTED_PARAMS = %i[uuid receipt_no receipt_date receipt_type warehouse_id supplier_id source_type source_ref_no status remarks received_by_id submitted_by_id submitted_at].freeze
  INDEX_COLUMNS = [
    { label: "Receipt No", key: :receipt_no },
    { label: "Warehouse", value: ->(record) { record.warehouse&.name || "-" } },
    { label: "Supplier", value: ->(record) { record.supplier&.name || "-" } },
    { label: "Type", key: :receipt_type },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :receipt_no, type: :text },
    { key: :receipt_date, type: :date },
    { key: :warehouse_id, label: "Warehouse", type: :select, collection: -> { Warehouse.order(:name).pluck(:name, :id) }, prompt: "Select warehouse" },
    { key: :supplier_id, label: "Supplier", type: :select, collection: -> { Supplier.order(:name).pluck(:name, :id) }, prompt: "Select supplier" },
    { key: :receipt_type, type: :select, collection: [%w[Inbound inbound], %w[Return return], %w[Transfer transfer]], prompt: "Select type" },
    { key: :source_type, type: :select, collection: [["Packing List", "packing_list"], ["Shipment", "shipment"], ["Manual", "manual"]], prompt: "Select source" },
    { key: :source_ref_no, type: :text, label: "Source Ref No" },
    { key: :status, type: :select, collection: [%w[Draft draft], %w[Submitted submitted], ["QC Pending", "qc_pending"], %w[Completed completed], %w[Cancelled cancelled]], prompt: "Select status" },
    { key: :received_by_id, label: "Received By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :submitted_by_id, label: "Submitted By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :submitted_at, type: :datetime_local, label: "Submitted At" },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { receipt_date: Date.current, receipt_type: "inbound", source_type: "packing_list", status: "draft", received_by_id: current_user&.id, submitted_by_id: current_user&.id }
  }
end
