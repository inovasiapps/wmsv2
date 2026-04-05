# frozen_string_literal: true

class WmsKd::PartTraceLogsController < Transactions::CatalogController
  RESOURCE_CLASS = PartTraceLog
  RESOURCE_LABEL = "Traceability"
  PAGE_SUBTITLE = "WMS KD / Inventory"
  PERMITTED_PARAMS = %i[trace_no event_at part_id case_mark_no lot_no source_module source_ref_id remarks].freeze
  INDEX_COLUMNS = [
    { label: "Trace No", key: :trace_no },
    { label: "Part", value: ->(record) { record.part&.part_no || "-" } },
    { label: "Case Mark", key: :case_mark_no },
    { label: "Lot No", key: :lot_no },
    { label: "Source Module", key: :source_module }
  ].freeze
  FORM_FIELDS = [
    { key: :trace_no, type: :text },
    { key: :event_at, type: :datetime_local },
    { key: :part_id, label: "Part", type: :select, collection: -> { Part.order(:part_no).pluck(:part_no, :id) }, prompt: "Select part" },
    { key: :case_mark_no, type: :text },
    { key: :lot_no, type: :text },
    { key: :source_module, type: :text },
    { key: :source_ref_id, type: :number },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { event_at: Time.current, source_module: "inventory" }
  }
end
