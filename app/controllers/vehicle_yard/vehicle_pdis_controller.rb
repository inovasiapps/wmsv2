# frozen_string_literal: true

class VehicleYard::VehiclePdisController < Transactions::CatalogController
  RESOURCE_CLASS = VehiclePdi
  RESOURCE_LABEL = "Vehicle PDI"
  PAGE_SUBTITLE = "Vehicle & Yard / Inspection"
  PERMITTED_PARAMS = %i[pdi_no checked_at vehicle_id inspection_template_id template_id checked_by_id washing_status result remarks].freeze
  INDEX_COLUMNS = [
    { label: "PDI No", key: :pdi_no },
    { label: "VIN", value: ->(record) { record.vehicle&.vin || "-" } },
    { label: "Template", value: ->(record) { record.inspection_template&.name || "-" } },
    { label: "Result", value: ->(record) { record.result.to_s.humanize } },
    { label: "Checked At", value: ->(record) { record.checked_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :pdi_no, type: :text },
    { key: :checked_at, type: :datetime_local },
    { key: :vehicle_id, label: "Vehicle", type: :select, collection: -> { Vehicle.order(:vin).pluck(:vin, :id) }, prompt: "Select vehicle" },
    { key: :inspection_template_id, label: "Inspection Template", type: :select, collection: -> { InspectionTemplate.order(:name).pluck(:name, :id) }, prompt: "Select template" },
    { key: :checked_by_id, label: "Checked By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :washing_status, type: :select, collection: [["Not Washed", "not_washed"], ["Washed", "washed"]], prompt: "Select washing status" },
    { key: :result, type: :select, collection: [["Pending", "pending"], ["Pass", "pass"], ["Fail", "fail"]], prompt: "Select result" },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { checked_at: Time.current, checked_by_id: current_user&.id, washing_status: "not_washed", result: "pending" }
  }
  ATTRIBUTE_NORMALIZER = lambda { |attrs|
    attrs[:template_id] = attrs[:inspection_template_id] if attrs[:inspection_template_id].present?
    attrs
  }
end
