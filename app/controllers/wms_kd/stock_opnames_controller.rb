# frozen_string_literal: true

class WmsKd::StockOpnamesController < Transactions::CatalogController
  RESOURCE_CLASS = StockOpname
  RESOURCE_LABEL = "Stock Opname"
  PAGE_SUBTITLE = "WMS KD / Inventory Control"
  PERMITTED_PARAMS = %i[opname_no start_date end_date warehouse_id freeze_scope variance_total status created_by_id approved_by_id].freeze
  INDEX_COLUMNS = [
    { label: "Opname No", key: :opname_no },
    { label: "Warehouse", value: ->(record) { record.warehouse&.name || "-" } },
    { label: "Freeze Scope", key: :freeze_scope },
    { label: "Variance Total", key: :variance_total },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :opname_no, type: :text },
    { key: :start_date, type: :date },
    { key: :end_date, type: :date },
    { key: :warehouse_id, label: "Warehouse", type: :select, collection: -> { Warehouse.order(:name).pluck(:name, :id) }, prompt: "Select warehouse" },
    { key: :freeze_scope, type: :select, collection: [["Warehouse", "warehouse"], ["Location", "location"], ["Part", "part"]], prompt: "Select freeze scope" },
    { key: :variance_total, type: :number, step: "0.0001" },
    { key: :status, type: :select, collection: [%w[Draft draft], %w[Submitted submitted], %w[Approved approved], %w[Completed completed]], prompt: "Select status" },
    { key: :created_by_id, label: "Created By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :approved_by_id, label: "Approved By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { start_date: Date.current, end_date: Date.current, freeze_scope: "warehouse", status: "draft", created_by_id: current_user&.id }
  }
end
