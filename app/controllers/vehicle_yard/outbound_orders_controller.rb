# frozen_string_literal: true

class VehicleYard::OutboundOrdersController < Transactions::CatalogController
  RESOURCE_CLASS = OutboundOrder
  RESOURCE_LABEL = "Outbound Order"
  PAGE_SUBTITLE = "Vehicle & Yard / Outbound"
  PERMITTED_PARAMS = %i[outbound_no outbound_date outbound_type request_source outbound_request_id dealer_id carrier_id destination_id sales_order_no delivery_order_no status created_by_id].freeze
  INDEX_COLUMNS = [
    { label: "Outbound No", key: :outbound_no },
    { label: "Dealer", value: ->(record) { record.dealer&.name || "-" } },
    { label: "Carrier", value: ->(record) { record.carrier&.name || "-" } },
    { label: "Destination", value: ->(record) { record.destination&.name || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :outbound_no, type: :text },
    { key: :outbound_date, type: :date },
    { key: :outbound_type, type: :select, collection: [%w[Dealer dealer], %w[Transfer transfer], %w[Export export]], prompt: "Select type" },
    { key: :request_source, type: :select, collection: [%w[DMS dms], %w[Manual manual], %w[SAP sap]], prompt: "Select source" },
    { key: :outbound_request_id, label: "Outbound Request", type: :select, collection: -> { OutboundRequest.order(:request_no).pluck(:request_no, :id) }, prompt: "Select request" },
    { key: :dealer_id, label: "Dealer", type: :select, collection: -> { Dealer.order(:name).pluck(:name, :id) }, prompt: "Select dealer" },
    { key: :carrier_id, label: "Carrier", type: :select, collection: -> { CarCarrier.order(:name).pluck(:name, :id) }, prompt: "Select carrier" },
    { key: :destination_id, label: "Destination", type: :select, collection: -> { Destination.order(:name).pluck(:name, :id) }, prompt: "Select destination" },
    { key: :sales_order_no, type: :text },
    { key: :delivery_order_no, type: :text },
    { key: :status, type: :select, collection: [%w[Draft draft], %w[Released released], %w[Loading loading], %w[Dispatched dispatched], %w[Completed completed]], prompt: "Select status" },
    { key: :created_by_id, label: "Created By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { outbound_date: Date.current, outbound_type: "dealer", request_source: "manual", status: "draft", created_by_id: current_user&.id }
  }
end
