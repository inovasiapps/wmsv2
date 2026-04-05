# frozen_string_literal: true

class VehicleYard::VehicleMovementsController < Transactions::CatalogController
  RESOURCE_CLASS = VehicleMovement
  RESOURCE_LABEL = "Vehicle Movement"
  PAGE_SUBTITLE = "Vehicle & Yard / Yard Operations"
  PERMITTED_PARAMS = %i[movement_no moved_at vehicle_id source_slot_id destination_slot_id movement_reason moved_by_id remarks].freeze
  INDEX_COLUMNS = [
    { label: "Movement No", key: :movement_no },
    { label: "VIN", value: ->(record) { record.vehicle&.vin || "-" } },
    { label: "Source", value: ->(record) { record.source_slot&.slot_code || record.source_slot&.code || "-" } },
    { label: "Destination", value: ->(record) { record.destination_slot&.slot_code || record.destination_slot&.code || "-" } },
    { label: "Reason", key: :movement_reason }
  ].freeze
  FORM_FIELDS = [
    { key: :movement_no, type: :text },
    { key: :moved_at, type: :datetime_local },
    { key: :vehicle_id, label: "Vehicle", type: :select, collection: -> { Vehicle.order(:vin).pluck(:vin, :id) }, prompt: "Select vehicle" },
    { key: :source_slot_id, label: "Source Slot", type: :select, collection: -> { YardSlot.order(:code).pluck(Arel.sql("COALESCE(slot_code, code)"), :id) }, prompt: "Select source slot" },
    { key: :destination_slot_id, label: "Destination Slot", type: :select, collection: -> { YardSlot.order(:code).pluck(Arel.sql("COALESCE(slot_code, code)"), :id) }, prompt: "Select destination slot" },
    { key: :movement_reason, type: :select, collection: [["Reposition", "reposition"], ["Loading", "loading"], ["Inspection", "inspection"], ["Repair", "repair"]], prompt: "Select reason" },
    { key: :moved_by_id, label: "Moved By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { moved_at: Time.current, moved_by_id: current_user&.id, movement_reason: "reposition" }
  }
end
