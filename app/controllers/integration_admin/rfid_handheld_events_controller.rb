# frozen_string_literal: true

class IntegrationAdmin::RfidHandheldEventsController < Transactions::CatalogController
  RESOURCE_CLASS = RfidHandheldEvent
  RESOURCE_LABEL = "RFID Handheld Event"
  PAGE_SUBTITLE = "Integration & Admin / RFID Events"
  PERMITTED_PARAMS = %i[device_code epc_code operator_id scanned_at raw_payload].freeze
  INDEX_COLUMNS = [
    { label: "Device", key: :device_code },
    { label: "EPC", key: :epc_code },
    { label: "Operator", value: ->(record) { record.operator&.email || "-" } },
    { label: "Scanned At", value: ->(record) { record.scanned_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :device_code, type: :text },
    { key: :epc_code, type: :text },
    { key: :operator_id, label: "Operator", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select operator" },
    { key: :scanned_at, type: :datetime_local },
    { key: :raw_payload, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda { { scanned_at: Time.current } }
end
