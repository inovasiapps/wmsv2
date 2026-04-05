# frozen_string_literal: true

class VehicleYard::ActualOutboundsController < Transactions::CatalogController
  RESOURCE_CLASS = ActualOutbound
  RESOURCE_LABEL = "Actual Outbound"
  PAGE_SUBTITLE = "Vehicle & Yard / Outbound"
  PERMITTED_PARAMS = %i[actual_outbound_no actual_outbound_date outbound_order_id carrier_id confirmed_by_id gate_no gate_out_date remarks].freeze
  INDEX_COLUMNS = [
    { label: "Actual Outbound No", key: :actual_outbound_no },
    { label: "Outbound Order", value: ->(record) { record.outbound_order&.outbound_no || "-" } },
    { label: "Carrier", value: ->(record) { record.carrier&.name || "-" } },
    { label: "Gate", key: :gate_no },
    { label: "Date", value: ->(record) { record.actual_outbound_date&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :actual_outbound_no, type: :text },
    { key: :actual_outbound_date, type: :datetime_local },
    { key: :outbound_order_id, label: "Outbound Order", type: :select, collection: -> { OutboundOrder.order(:outbound_no).pluck(:outbound_no, :id) }, prompt: "Select outbound order" },
    { key: :carrier_id, label: "Carrier", type: :select, collection: -> { CarCarrier.order(:name).pluck(:name, :id) }, prompt: "Select carrier" },
    { key: :confirmed_by_id, label: "Confirmed By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :gate_no, type: :text },
    { key: :gate_out_date, type: :datetime_local },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { actual_outbound_date: Time.current, confirmed_by_id: current_user&.id }
  }
end
