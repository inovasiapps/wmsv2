# frozen_string_literal: true

class VehicleYard::GateOutsController < Transactions::CatalogController
  RESOURCE_CLASS = GateOut
  RESOURCE_LABEL = "Gate Out"
  PAGE_SUBTITLE = "Vehicle & Yard / Outbound"
  PERMITTED_PARAMS = %i[gate_out_no gate_out_time gate_out_date gate_no vehicle_id outbound_order_id actual_outbound_id verified_by_id confirmed_by].freeze
  INDEX_COLUMNS = [
    { label: "Gate Out No", key: :gate_out_no },
    { label: "VIN", value: ->(record) { record.vehicle&.vin || "-" } },
    { label: "Outbound Order", value: ->(record) { record.outbound_order&.outbound_no || "-" } },
    { label: "Gate", key: :gate_no },
    { label: "Gate Out Time", value: ->(record) { record.gate_out_time&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :gate_out_no, type: :text },
    { key: :gate_out_time, type: :datetime_local },
    { key: :gate_out_date, type: :datetime_local },
    { key: :gate_no, type: :text },
    { key: :vehicle_id, label: "Vehicle", type: :select, collection: -> { Vehicle.order(:vin).pluck(:vin, :id) }, prompt: "Select vehicle" },
    { key: :outbound_order_id, label: "Outbound Order", type: :select, collection: -> { OutboundOrder.order(:outbound_no).pluck(:outbound_no, :id) }, prompt: "Select outbound order" },
    { key: :actual_outbound_id, label: "Actual Outbound", type: :select, collection: -> { ActualOutbound.order(:actual_outbound_no).pluck(:actual_outbound_no, :id) }, prompt: "Select actual outbound" },
    { key: :verified_by_id, label: "Verified By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { gate_out_time: Time.current, gate_out_date: Time.current, verified_by_id: current_user&.id, confirmed_by: current_user&.id }
  }
end
