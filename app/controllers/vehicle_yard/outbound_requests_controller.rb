# frozen_string_literal: true

class VehicleYard::OutboundRequestsController < Transactions::CatalogController
  RESOURCE_CLASS = OutboundRequest
  RESOURCE_LABEL = "Outbound Request"
  PAGE_SUBTITLE = "Vehicle & Yard / Outbound"
  PERMITTED_PARAMS = %i[request_no request_date outbound_type source_system request_source dealer_id sales_order_no status].freeze
  INDEX_COLUMNS = [
    { label: "Request No", key: :request_no },
    { label: "Dealer", value: ->(record) { record.dealer&.name || "-" } },
    { label: "Type", value: ->(record) { record.outbound_type.to_s.humanize } },
    { label: "Source", value: ->(record) { record.source_system.to_s.upcase } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :request_no, type: :text },
    { key: :request_date, type: :datetime_local },
    { key: :outbound_type, type: :select, collection: [%w[Dealer dealer], %w[Transfer transfer], %w[Export export]], prompt: "Select type" },
    { key: :source_system, type: :select, collection: [%w[DMS dms], %w[SAP sap], %w[Manual manual]], prompt: "Select source system" },
    { key: :request_source, type: :select, collection: [%w[DMS dms], %w[Portal portal], %w[Manual manual]], prompt: "Select request source" },
    { key: :dealer_id, label: "Dealer", type: :select, collection: -> { Dealer.order(:name).pluck(:name, :id) }, prompt: "Select dealer" },
    { key: :sales_order_no, type: :text },
    { key: :status, type: :select, collection: [%w[New new], %w[Released released], %w[Processed processed], %w[Cancelled cancelled]], prompt: "Select status" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { request_date: Time.current, outbound_type: "dealer", source_system: "manual", request_source: "manual", status: "new" }
  }
end
