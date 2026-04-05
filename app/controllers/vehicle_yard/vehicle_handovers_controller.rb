# frozen_string_literal: true

class VehicleYard::VehicleHandoversController < Transactions::CatalogController
  RESOURCE_CLASS = VehicleHandover
  RESOURCE_LABEL = "Vehicle Handover"
  PAGE_SUBTITLE = "Vehicle & Yard / Vehicle Inbound"
  PERMITTED_PARAMS = %i[handover_no handover_date vehicle_id source_line_id target_yard_area_id status received_by_id remarks].freeze
  INDEX_COLUMNS = [
    { label: "Handover No", key: :handover_no },
    { label: "VIN", value: ->(record) { record.vehicle&.vin || "-" } },
    { label: "Source Line", value: ->(record) { record.source_line&.name || "-" } },
    { label: "Yard Area", value: ->(record) { record.target_yard_area&.name || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :handover_no, type: :text },
    { key: :handover_date, type: :date },
    { key: :vehicle_id, label: "Vehicle", type: :select, collection: -> { Vehicle.order(:vin).pluck(:vin, :id) }, prompt: "Select vehicle" },
    { key: :source_line_id, label: "Source Line", type: :select, collection: -> { ProductionLine.order(:name).pluck(:name, :id) }, prompt: "Select production line" },
    { key: :target_yard_area_id, label: "Target Yard Area", type: :select, collection: -> { YardArea.order(:name).pluck(:name, :id) }, prompt: "Select yard area" },
    { key: :status, type: :select, collection: [%w[Created created], %w[Received received], %w[Completed completed]], prompt: "Select status" },
    { key: :received_by_id, label: "Received By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { handover_date: Date.current, status: "created", received_by_id: current_user&.id }
  }
end
