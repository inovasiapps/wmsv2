# frozen_string_literal: true

class WmsKd::TransfersController < Transactions::CatalogController
  RESOURCE_CLASS = Transfer
  RESOURCE_LABEL = "Transfer"
  PAGE_SUBTITLE = "WMS KD / Inventory"
  PERMITTED_PARAMS = %i[transfer_no transfer_date transfer_type source_warehouse_id destination_warehouse_id reason_code_id status created_by_id performed_by].freeze
  INDEX_COLUMNS = [
    { label: "Transfer No", key: :transfer_no },
    { label: "From", value: ->(record) { record.source_warehouse&.name || "-" } },
    { label: "To", value: ->(record) { record.destination_warehouse&.name || "-" } },
    { label: "Type", value: ->(record) { record.transfer_type.to_s.humanize } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :transfer_no, type: :text },
    { key: :transfer_date, type: :datetime_local },
    { key: :transfer_type, type: :select, collection: [%w[Internal internal], %w[Warehouse warehouse], %w[Return return]], prompt: "Select type" },
    { key: :source_warehouse_id, label: "Source Warehouse", type: :select, collection: -> { Warehouse.order(:name).pluck(:name, :id) }, prompt: "Select source warehouse" },
    { key: :destination_warehouse_id, label: "Destination Warehouse", type: :select, collection: -> { Warehouse.order(:name).pluck(:name, :id) }, prompt: "Select destination warehouse" },
    { key: :reason_code_id, label: "Reason Code", type: :select, collection: -> { ReasonCode.order(:name).pluck(:name, :id) }, prompt: "Select reason" },
    { key: :status, type: :select, collection: [%w[Draft draft], %w[Released released], %w[InProgress in_progress], %w[Completed completed]], prompt: "Select status" },
    { key: :created_by_id, label: "Created By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { transfer_date: Time.current, transfer_type: "internal", status: "draft", created_by_id: current_user&.id, performed_by: current_user&.id }
  }
end
