# frozen_string_literal: true

class WmsKd::PutawaysController < Transactions::CatalogController
  RESOURCE_CLASS = Putaway
  RESOURCE_LABEL = "Putaway"
  PAGE_SUBTITLE = "WMS KD / Inbound"
  PERMITTED_PARAMS = %i[uuid putaway_no putaway_date warehouse_id status performed_by_id].freeze
  INDEX_COLUMNS = [
    { label: "Putaway No", key: :putaway_no },
    { label: "Warehouse", value: ->(record) { record.warehouse&.name || "-" } },
    { label: "Performed By", value: ->(record) { record.performed_by&.email || "-" } },
    { label: "Date", value: ->(record) { record.putaway_date&.strftime("%d %b %Y %H:%M") || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :putaway_no, type: :text },
    { key: :putaway_date, type: :datetime_local },
    { key: :warehouse_id, label: "Warehouse", type: :select, collection: -> { Warehouse.order(:name).pluck(:name, :id) }, prompt: "Select warehouse" },
    { key: :status, type: :select, collection: [%w[Draft draft], ["In Progress", "in_progress"], %w[Completed completed], %w[Cancelled cancelled]], prompt: "Select status" },
    { key: :performed_by_id, label: "Performed By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { putaway_date: Time.current, performed_by_id: current_user&.id, status: "draft" }
  }
end
