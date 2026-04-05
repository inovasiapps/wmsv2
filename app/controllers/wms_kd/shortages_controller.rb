# frozen_string_literal: true

class WmsKd::ShortagesController < Transactions::CatalogController
  RESOURCE_CLASS = Shortage
  RESOURCE_LABEL = "Shortage Monitor"
  PAGE_SUBTITLE = "WMS KD / Inventory"
  PERMITTED_PARAMS = %i[shortage_no part_id source_type source_id source_module source_ref_id expected_qty actual_qty required_qty available_qty shortage_qty status].freeze
  INDEX_COLUMNS = [
    { label: "Shortage No", key: :shortage_no },
    { label: "Part", value: ->(record) { record.part&.part_no || "-" } },
    { label: "Source Module", key: :source_module },
    { label: "Shortage Qty", key: :shortage_qty },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :shortage_no, type: :text },
    { key: :part_id, label: "Part", type: :select, collection: -> { Part.order(:part_no).pluck(:part_no, :id) }, prompt: "Select part" },
    { key: :source_type, type: :text },
    { key: :source_id, type: :number },
    { key: :source_module, type: :text },
    { key: :source_ref_id, type: :number },
    { key: :expected_qty, type: :number, step: "0.0001" },
    { key: :actual_qty, type: :number, step: "0.0001" },
    { key: :required_qty, type: :number, step: "0.0001" },
    { key: :available_qty, type: :number, step: "0.0001" },
    { key: :shortage_qty, type: :number, step: "0.0001" },
    { key: :status, type: :select, collection: [["Open", "open"], ["Investigating", "investigating"], ["Resolved", "resolved"]], prompt: "Select status" }
  ].freeze
  DEFAULT_ATTRIBUTES = { status: "open", source_type: "IssueHeader", source_module: "production_supply" }.freeze
end
