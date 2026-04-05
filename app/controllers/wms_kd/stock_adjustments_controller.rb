# frozen_string_literal: true

class WmsKd::StockAdjustmentsController < Transactions::CatalogController
  RESOURCE_CLASS = StockAdjustment
  RESOURCE_LABEL = "Stock Adjustment"
  PAGE_SUBTITLE = "WMS KD / Inventory"
  PERMITTED_PARAMS = %i[adjustment_no adjustment_date warehouse_id reason_code_id requested_by_id approved_by_id approved_at status remarks].freeze
  INDEX_COLUMNS = [
    { label: "Adjustment No", key: :adjustment_no },
    { label: "Warehouse", value: ->(record) { record.warehouse&.name || "-" } },
    { label: "Reason", value: ->(record) { record.reason_code&.name || "-" } },
    { label: "Requested By", value: ->(record) { record.requested_by&.email || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :adjustment_no, type: :text },
    { key: :adjustment_date, type: :datetime_local },
    { key: :warehouse_id, label: "Warehouse", type: :select, collection: -> { Warehouse.order(:name).pluck(:name, :id) }, prompt: "Select warehouse" },
    { key: :reason_code_id, label: "Reason Code", type: :select, collection: -> { ReasonCode.order(:name).pluck(:name, :id) }, prompt: "Select reason" },
    { key: :requested_by_id, label: "Requested By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :approved_by_id, label: "Approved By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :approved_at, type: :datetime_local },
    { key: :status, type: :select, collection: [%w[Draft draft], %w[Submitted submitted], %w[Approved approved], %w[Rejected rejected]], prompt: "Select status" },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { adjustment_date: Time.current, requested_by_id: current_user&.id, status: "draft" }
  }
end
