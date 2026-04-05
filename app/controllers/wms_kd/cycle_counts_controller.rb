# frozen_string_literal: true

class WmsKd::CycleCountsController < Transactions::CatalogController
  RESOURCE_CLASS = CycleCount
  RESOURCE_LABEL = "Cycle Count"
  PAGE_SUBTITLE = "WMS KD / Inventory Control"
  PERMITTED_PARAMS = %i[count_no schedule_date count_date warehouse_id scope_type scope_ref_id status created_by_id].freeze
  INDEX_COLUMNS = [
    { label: "Count No", key: :count_no },
    { label: "Warehouse", value: ->(record) { record.warehouse&.name || "-" } },
    { label: "Scope Type", key: :scope_type },
    { label: "Schedule Date", value: ->(record) { record.schedule_date&.strftime("%d %b %Y") || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :count_no, type: :text },
    { key: :schedule_date, type: :date },
    { key: :count_date, type: :date },
    { key: :warehouse_id, label: "Warehouse", type: :select, collection: -> { Warehouse.order(:name).pluck(:name, :id) }, prompt: "Select warehouse" },
    { key: :scope_type, type: :select, collection: [["Warehouse", "Warehouse"], ["Location", "StorageLocation"], ["Part", "Part"]], prompt: "Select scope" },
    { key: :scope_ref_id, type: :number, label: "Scope Ref ID" },
    { key: :status, type: :select, collection: [%w[Scheduled scheduled], %w[InProgress in_progress], %w[Completed completed]], prompt: "Select status" },
    { key: :created_by_id, label: "Created By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { schedule_date: Date.current, count_date: Date.current, scope_type: "Warehouse", status: "scheduled", created_by_id: current_user&.id }
  }
end
