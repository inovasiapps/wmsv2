# frozen_string_literal: true

class WmsKd::PackingListValidationsController < Transactions::CatalogController
  RESOURCE_CLASS = PackingListHeader
  RESOURCE_LABEL = "Packing List Validation"
  PAGE_SUBTITLE = "WMS KD / Shipment & Packing"
  PERMITTED_PARAMS = %i[packing_list_no kd_shipment_id source_system packing_date import_file_name import_status uploaded_by_id].freeze
  INDEX_COLUMNS = [
    { label: "Packing List No", key: :packing_list_no },
    { label: "Shipment", value: ->(record) { record.kd_shipment&.shipment_no || "-" } },
    { label: "File", key: :import_file_name },
    { label: "Validation Status", value: ->(record) { record.import_status.to_s.humanize } },
    { label: "Uploaded By", value: ->(record) { record.uploaded_by&.email || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :packing_list_no, type: :text },
    { key: :kd_shipment_id, label: "KD Shipment", type: :select, collection: -> { KdShipment.order(:shipment_no).pluck(:shipment_no, :id) }, prompt: "Select shipment" },
    { key: :source_system, type: :select, collection: [%w[Manual manual], %w[TMS tms], %w[API api]], prompt: "Select source" },
    { key: :packing_date, type: :date },
    { key: :import_file_name, type: :text, label: "Import File Name" },
    { key: :import_status, type: :select, collection: [%w[Draft draft], %w[Parsed parsed], %w[Failed failed], %w[Validated validated]], prompt: "Select status" },
    { key: :uploaded_by_id, label: "Uploaded By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { packing_date: Date.current, source_system: "manual", import_status: "draft", uploaded_by_id: current_user&.id }
  }
end
