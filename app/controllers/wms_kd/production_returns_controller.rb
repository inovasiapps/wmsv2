# frozen_string_literal: true

class WmsKd::ProductionReturnsController < Transactions::CatalogController
  RESOURCE_CLASS = ProductionReturn
  RESOURCE_LABEL = "Production Return"
  PAGE_SUBTITLE = "WMS KD / Production Supply"
  PERMITTED_PARAMS = %i[return_no return_date production_line_id returned_by_id status].freeze
  INDEX_COLUMNS = [
    { label: "Return No", key: :return_no },
    { label: "Production Line", value: ->(record) { record.production_line&.name || "-" } },
    { label: "Return Date", value: ->(record) { record.return_date&.strftime("%d %b %Y %H:%M") || "-" } },
    { label: "Returned By", value: ->(record) { record.returned_by&.email || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :return_no, type: :text },
    { key: :return_date, type: :datetime_local },
    { key: :production_line_id, label: "Production Line", type: :select, collection: -> { ProductionLine.order(:name).pluck(:name, :id) }, prompt: "Select line" },
    { key: :returned_by_id, label: "Returned By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :status, type: :select, collection: [["Draft", "draft"], ["Submitted", "submitted"], ["Completed", "completed"]], prompt: "Select status" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { return_date: Time.current, returned_by_id: current_user&.id, status: "draft" }
  }
end
