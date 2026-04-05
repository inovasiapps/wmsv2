# frozen_string_literal: true

class WmsKd::ShipmentsController < Transactions::CatalogController
  RESOURCE_CLASS = KdShipment
  RESOURCE_LABEL = "Shipment Intake"
  PAGE_SUBTITLE = "WMS KD / Shipment & Packing"
  PERMITTED_PARAMS = %i[uuid shipment_no shipment_date eta_date etd_date arrival_date shipment_type source_system source_ref_no supplier_id vessel_name status created_by_id].freeze
  INDEX_COLUMNS = [
    { label: "Shipment No", key: :shipment_no },
    { label: "Supplier", value: ->(record) { record.supplier&.name || "-" } },
    { label: "Shipment Type", value: ->(record) { record.shipment_type.to_s.humanize } },
    { label: "ETA", value: ->(record) { record.eta_date&.strftime("%d %b %Y") || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :shipment_no, type: :text },
    { key: :shipment_date, type: :date },
    { key: :eta_date, type: :date },
    { key: :etd_date, type: :date },
    { key: :arrival_date, type: :date },
    { key: :shipment_type, type: :select, collection: [%w[Import import], %w[Local local], %w[Return return]], prompt: "Select type" },
    { key: :source_system, type: :select, collection: [%w[TMS tms], %w[Manual manual], %w[API api]], prompt: "Select source" },
    { key: :source_ref_no, type: :text, label: "Source Ref No" },
    { key: :supplier_id, label: "Supplier", type: :select, collection: -> { Supplier.order(:name).pluck(:name, :id) }, prompt: "Select supplier" },
    { key: :vessel_name, type: :text },
    { key: :status, type: :select, collection: [%w[Draft draft], %w[Submitted submitted], %w[Arrived arrived], %w[Completed completed]], prompt: "Select status" },
    { key: :created_by_id, label: "Created By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { shipment_date: Date.current, shipment_type: "import", source_system: "manual", status: "draft", created_by_id: current_user&.id }
  }
end
