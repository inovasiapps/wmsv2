# frozen_string_literal: true

class VehicleYard::VehiclePositioningsController < Transactions::CatalogController
  RESOURCE_CLASS = VehiclePositioning
  RESOURCE_LABEL = "Vehicle Positioning"
  PAGE_SUBTITLE = "Vehicle & Yard / Yard Operations"
  PERMITTED_PARAMS = %i[positioning_no positioned_at vehicle_id yard_slot_id slot_id positioned_by_id remarks].freeze
  INDEX_COLUMNS = [
    { label: "Positioning No", key: :positioning_no },
    { label: "VIN", value: ->(record) { record.vehicle&.vin || "-" } },
    { label: "Slot", value: ->(record) { record.yard_slot&.slot_code || record.yard_slot&.code || "-" } },
    { label: "Positioned By", value: ->(record) { record.positioned_by&.email || "-" } },
    { label: "Positioned At", value: ->(record) { record.positioned_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :positioning_no, type: :text },
    { key: :positioned_at, type: :datetime_local },
    { key: :vehicle_id, label: "Vehicle", type: :select, collection: -> { Vehicle.order(:vin).pluck(:vin, :id) }, prompt: "Select vehicle" },
    { key: :yard_slot_id, label: "Yard Slot", type: :select, collection: -> { YardSlot.order(:code).pluck(Arel.sql("COALESCE(slot_code, code)"), :id) }, prompt: "Select yard slot" },
    { key: :positioned_by_id, label: "Positioned By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { positioned_at: Time.current, positioned_by_id: current_user&.id }
  }
  ATTRIBUTE_NORMALIZER = lambda { |attrs|
    attrs[:slot_id] = attrs[:yard_slot_id] if attrs[:yard_slot_id].present?
    attrs
  }
end
