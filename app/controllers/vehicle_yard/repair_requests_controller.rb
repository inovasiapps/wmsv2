# frozen_string_literal: true

class VehicleYard::RepairRequestsController < Transactions::CatalogController
  RESOURCE_CLASS = RepairRequest
  RESOURCE_LABEL = "Repair Request"
  PAGE_SUBTITLE = "Vehicle & Yard / Inspection"
  PERMITTED_PARAMS = %i[repair_no request_date vehicle_id vehicle_damage_id repair_status requested_by_id completed_at].freeze
  INDEX_COLUMNS = [
    { label: "Repair No", key: :repair_no },
    { label: "VIN", value: ->(record) { record.vehicle&.vin || "-" } },
    { label: "Damage No", value: ->(record) { record.vehicle_damage&.damage_no || "-" } },
    { label: "Status", value: ->(record) { record.repair_status.to_s.humanize } },
    { label: "Request Date", value: ->(record) { record.request_date&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :repair_no, type: :text },
    { key: :request_date, type: :datetime_local },
    { key: :vehicle_id, label: "Vehicle", type: :select, collection: -> { Vehicle.order(:vin).pluck(:vin, :id) }, prompt: "Select vehicle" },
    { key: :vehicle_damage_id, label: "Vehicle Damage", type: :select, collection: -> { VehicleDamage.order(:damage_no).pluck(:damage_no, :id) }, prompt: "Select damage" },
    { key: :repair_status, type: :select, collection: [["Open", "open"], ["In Progress", "in_progress"], ["Completed", "completed"]], prompt: "Select status" },
    { key: :requested_by_id, label: "Requested By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :completed_at, type: :datetime_local }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { request_date: Time.current, requested_by_id: current_user&.id, repair_status: "open" }
  }
end
