# frozen_string_literal: true

class MasterData::InventoryStatusesController < MasterData::CatalogController
  RESOURCE_CLASS = InventoryStatus
  RESOURCE_LABEL = "Inventory Status"
  PERMITTED_PARAMS = %i[code name available_flag usable_flag active].freeze
  INDEX_COLUMNS = [
    { label: "Code", key: :code },
    { label: "Name", key: :name },
    { label: "Available", value: ->(record) { record.available_flag? ? "Yes" : "No" } },
    { label: "Usable", value: ->(record) { record.usable_flag? ? "Yes" : "No" } }
  ].freeze
  FORM_FIELDS = [
    { key: :code, type: :text },
    { key: :name, type: :text },
    { key: :available_flag, type: :select, collection: [["Yes", true], ["No", false]] },
    { key: :usable_flag, type: :select, collection: [["Yes", true], ["No", false]] },
    { key: :active, type: :select, collection: [["Active", true], ["Inactive", false]] }
  ].freeze
  DEFAULT_ATTRIBUTES = { active: true, available_flag: true, usable_flag: true }.freeze
end
