# frozen_string_literal: true

class MasterData::ProductionLinesController < MasterData::CatalogController
  RESOURCE_CLASS = ProductionLine
  RESOURCE_LABEL = "Production Line"
  PERMITTED_PARAMS = %i[code name area_name active].freeze
  INDEX_COLUMNS = [
    { label: "Code", key: :code },
    { label: "Name", key: :name },
    { label: "Area", key: :area_name },
    { label: "Active", value: ->(record) { record.active? ? "Active" : "Inactive" } }
  ].freeze
  FORM_FIELDS = [
    { key: :code, type: :text },
    { key: :name, type: :text },
    { key: :area_name, type: :text },
    { key: :active, type: :select, collection: [["Active", true], ["Inactive", false]] }
  ].freeze
  DEFAULT_ATTRIBUTES = { active: true }.freeze
end
