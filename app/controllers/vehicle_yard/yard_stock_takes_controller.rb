# frozen_string_literal: true

class VehicleYard::YardStockTakesController < Transactions::CatalogController
  RESOURCE_CLASS = YardStockTake
  RESOURCE_LABEL = "Yard Stock Take"
  PAGE_SUBTITLE = "Vehicle & Yard / Yard Operations"
  PERMITTED_PARAMS = %i[stock_take_no stock_take_date yard_area_id method status created_by_id performed_by].freeze
  INDEX_COLUMNS = [
    { label: "Stock Take No", key: :stock_take_no },
    { label: "Yard Area", value: ->(record) { record.yard_area&.name || "-" } },
    { label: "Method", key: :method },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } },
    { label: "Date", value: ->(record) { record.stock_take_date&.strftime("%d %b %Y") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :stock_take_no, type: :text },
    { key: :stock_take_date, type: :date },
    { key: :yard_area_id, label: "Yard Area", type: :select, collection: -> { YardArea.order(:name).pluck(:name, :id) }, prompt: "Select yard area" },
    { key: :method, type: :select, collection: [["RFID", "rfid"], ["Handheld", "handheld"], ["Manual", "manual"]], prompt: "Select method" },
    { key: :status, type: :select, collection: [["Draft", "draft"], ["In Progress", "in_progress"], ["Completed", "completed"]], prompt: "Select status" },
    { key: :created_by_id, label: "Created By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { stock_take_date: Date.current, method: "rfid", status: "draft", created_by_id: current_user&.id, performed_by: current_user&.id }
  }
end
