# frozen_string_literal: true

class VehicleYard::VinRfidBindingsController < Transactions::CatalogController
  RESOURCE_CLASS = VinRfidBinding
  RESOURCE_LABEL = "VIN RFID Binding"
  PAGE_SUBTITLE = "Vehicle & Yard / Vehicle Inbound"
  PERMITTED_PARAMS = %i[vehicle_id rfid_tag_id bind_date bind_by_id active_flag].freeze
  INDEX_COLUMNS = [
    { label: "VIN", value: ->(record) { record.vehicle&.vin || "-" } },
    { label: "RFID Tag", value: ->(record) { record.rfid_tag&.tag_code || record.rfid_tag&.epc_code || "-" } },
    { label: "Bind Date", value: ->(record) { record.bind_date&.strftime("%d %b %Y %H:%M") || "-" } },
    { label: "Bind By", value: ->(record) { record.bind_by&.email || "-" } },
    { label: "Active", value: ->(record) { record.active_flag? ? "Active" : "Inactive" } }
  ].freeze
  FORM_FIELDS = [
    { key: :vehicle_id, label: "Vehicle", type: :select, collection: -> { Vehicle.order(:vin).pluck(:vin, :id) }, prompt: "Select vehicle" },
    { key: :rfid_tag_id, label: "RFID Tag", type: :select, collection: -> { RfidTag.order(:tag_code).pluck(Arel.sql("COALESCE(tag_code, epc_code)"), :id) }, prompt: "Select RFID tag" },
    { key: :bind_date, type: :datetime_local },
    { key: :bind_by_id, label: "Bind By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :active_flag, label: "Active", type: :select, collection: [["Active", true], ["Inactive", false]] }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { bind_date: Time.current, bind_by_id: current_user&.id, active_flag: true }
  }
end
