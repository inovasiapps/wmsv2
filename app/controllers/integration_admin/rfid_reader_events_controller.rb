# frozen_string_literal: true

class IntegrationAdmin::RfidReaderEventsController < Transactions::CatalogController
  RESOURCE_CLASS = RfidReaderEvent
  RESOURCE_LABEL = "RFID Reader Event"
  PAGE_SUBTITLE = "Integration & Admin / RFID Events"
  PERMITTED_PARAMS = %i[reader_code epc_code zone_code area_code read_at raw_payload].freeze
  INDEX_COLUMNS = [
    { label: "Reader", key: :reader_code },
    { label: "EPC", key: :epc_code },
    { label: "Zone", key: :zone_code },
    { label: "Area", key: :area_code },
    { label: "Read At", value: ->(record) { record.read_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :reader_code, type: :text },
    { key: :epc_code, type: :text },
    { key: :zone_code, type: :text },
    { key: :area_code, type: :text },
    { key: :read_at, type: :datetime_local },
    { key: :raw_payload, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda { { read_at: Time.current } }
end
