# frozen_string_literal: true

class VehicleYard::VehicleHoldLogsController < Transactions::CatalogController
  RESOURCE_CLASS = VehicleHoldLog
  RESOURCE_LABEL = "Vehicle Hold"
  PAGE_SUBTITLE = "Vehicle & Yard / Inspection"
  PERMITTED_PARAMS = %i[vehicle_id hold_reason_id hold_status hold_at hold_by_id released_at released_by_id remarks].freeze
  INDEX_COLUMNS = [
    { label: "VIN", value: ->(record) { record.vehicle&.vin || "-" } },
    { label: "Hold Reason", value: ->(record) { record.hold_reason&.name || "-" } },
    { label: "Status", value: ->(record) { record.hold_status.to_s.humanize } },
    { label: "Hold At", value: ->(record) { record.hold_at&.strftime("%d %b %Y %H:%M") || "-" } },
    { label: "Hold By", value: ->(record) { record.hold_by&.email || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :vehicle_id, label: "Vehicle", type: :select, collection: -> { Vehicle.order(:vin).pluck(:vin, :id) }, prompt: "Select vehicle" },
    { key: :hold_reason_id, label: "Hold Reason", type: :select, collection: -> { HoldReason.order(:name).pluck(:name, :id) }, prompt: "Select hold reason" },
    { key: :hold_status, type: :select, collection: [["Hold", "hold"], ["Released", "released"]], prompt: "Select hold status" },
    { key: :hold_at, type: :datetime_local },
    { key: :hold_by_id, label: "Hold By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :released_at, type: :datetime_local },
    { key: :released_by_id, label: "Released By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { hold_status: "hold", hold_at: Time.current, hold_by_id: current_user&.id }
  }
end
