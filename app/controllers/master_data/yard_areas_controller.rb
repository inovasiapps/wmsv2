# frozen_string_literal: true

class MasterData::YardAreasController < MasterData::CatalogController
  RESOURCE_CLASS = YardArea
  RESOURCE_LABEL = "Yard Area"
  PERMITTED_PARAMS = %i[code name site_type area_type site_code capacity_unit active].freeze
  INDEX_COLUMNS = [
    { label: "Code", key: :code },
    { label: "Name", key: :name },
    { label: "Site Type", key: :site_type },
    { label: "Capacity", key: :capacity_unit },
    { label: "Active", value: ->(record) { record.active? ? "Active" : "Inactive" } }
  ].freeze
  FORM_FIELDS = [
    { key: :code, type: :text },
    { key: :name, type: :text },
    { key: :site_type, type: :text },
    { key: :area_type, type: :text },
    { key: :capacity_unit, type: :number },
    { key: :active, type: :select, collection: [["Active", true], ["Inactive", false]] }
  ].freeze
  DEFAULT_ATTRIBUTES = { active: true }.freeze
end
