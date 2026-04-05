# frozen_string_literal: true

class VehicleYard::VehicleDamagesController < Transactions::CatalogController
  RESOURCE_CLASS = VehicleDamage
  RESOURCE_LABEL = "Vehicle Damage"
  PAGE_SUBTITLE = "Vehicle & Yard / Inspection"
  PERMITTED_PARAMS = %i[damage_no reported_at vehicle_id damage_type_id location_on_vehicle severity status photo_count reported_by_id remarks].freeze
  INDEX_COLUMNS = [
    { label: "Damage No", key: :damage_no },
    { label: "VIN", value: ->(record) { record.vehicle&.vin || "-" } },
    { label: "Damage Type", value: ->(record) { record.damage_type&.name || "-" } },
    { label: "Severity", key: :severity },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :damage_no, type: :text },
    { key: :reported_at, type: :datetime_local },
    { key: :vehicle_id, label: "Vehicle", type: :select, collection: -> { Vehicle.order(:vin).pluck(:vin, :id) }, prompt: "Select vehicle" },
    { key: :damage_type_id, label: "Damage Type", type: :select, collection: -> { DamageType.order(:name).pluck(:name, :id) }, prompt: "Select damage type" },
    { key: :location_on_vehicle, type: :text },
    { key: :severity, type: :select, collection: [["Minor", "minor"], ["Major", "major"], ["Critical", "critical"]], prompt: "Select severity" },
    { key: :status, type: :select, collection: [["Open", "open"], ["In Review", "in_review"], ["Closed", "closed"]], prompt: "Select status" },
    { key: :photo_count, type: :number },
    { key: :reported_by_id, label: "Reported By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { reported_at: Time.current, reported_by_id: current_user&.id, severity: "minor", status: "open", photo_count: 0 }
  }
end
