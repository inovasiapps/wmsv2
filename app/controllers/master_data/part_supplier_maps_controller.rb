# frozen_string_literal: true

class MasterData::PartSupplierMapsController < MasterData::CatalogController
  RESOURCE_CLASS = PartSupplierMap
  RESOURCE_LABEL = "Part Supplier Map"
  PERMITTED_PARAMS = %i[part_id supplier_id supplier_part_no is_primary active].freeze
  INDEX_COLUMNS = [
    { label: "Part", value: ->(record) { record.part&.part_no || "-" } },
    { label: "Supplier", value: ->(record) { record.supplier&.name || "-" } },
    { label: "Supplier Part No", key: :supplier_part_no },
    { label: "Primary", value: ->(record) { record.is_primary? ? "Yes" : "No" } },
    { label: "Active", value: ->(record) { record.active? ? "Active" : "Inactive" } }
  ].freeze
  FORM_FIELDS = [
    { key: :part_id, type: :select, collection: -> { Part.order(:part_no).pluck(:part_no, :id) }, prompt: "Select part" },
    { key: :supplier_id, type: :select, collection: -> { Supplier.order(:name).pluck(:name, :id) }, prompt: "Select supplier" },
    { key: :supplier_part_no, type: :text },
    { key: :is_primary, type: :select, collection: [["Yes", true], ["No", false]] },
    { key: :active, type: :select, collection: [["Active", true], ["Inactive", false]] }
  ].freeze
  DEFAULT_ATTRIBUTES = { active: true, is_primary: false }.freeze
end
