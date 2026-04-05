# frozen_string_literal: true

class WmsKd::KittingOrdersController < Transactions::CatalogController
  RESOURCE_CLASS = KittingOrder
  RESOURCE_LABEL = "Kitting Order"
  PAGE_SUBTITLE = "WMS KD / Production Supply"
  PERMITTED_PARAMS = %i[kitting_no kitting_type production_line_id request_no requested_by_id approved_by_id schedule_date status].freeze
  INDEX_COLUMNS = [
    { label: "Kitting No", key: :kitting_no },
    { label: "Production Line", value: ->(record) { record.production_line&.name || "-" } },
    { label: "Type", value: ->(record) { record.kitting_type.to_s.humanize } },
    { label: "Schedule Date", value: ->(record) { record.schedule_date&.strftime("%d %b %Y") || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :kitting_no, type: :text },
    { key: :kitting_type, type: :select, collection: [["Line Supply", "line_supply"], ["Sequence", "sequence"], ["Backorder", "backorder"]], prompt: "Select type" },
    { key: :production_line_id, label: "Production Line", type: :select, collection: -> { ProductionLine.order(:name).pluck(:name, :id) }, prompt: "Select line" },
    { key: :request_no, type: :text },
    { key: :requested_by_id, label: "Requested By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :approved_by_id, label: "Approved By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :schedule_date, type: :date },
    { key: :status, type: :select, collection: [["Draft", "draft"], ["Released", "released"], ["Picking", "picking"], ["Completed", "completed"]], prompt: "Select status" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { schedule_date: Date.current, requested_by_id: current_user&.id, status: "draft", kitting_type: "line_supply" }
  }
end
