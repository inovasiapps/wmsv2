# frozen_string_literal: true

class MasterData::TowingCompaniesController < MasterData::CatalogController
  RESOURCE_CLASS = TowingCompany
  RESOURCE_LABEL = "Towing Company"
  PERMITTED_PARAMS = %i[code name active].freeze
  INDEX_COLUMNS = [
    { label: "Code", key: :code },
    { label: "Name", key: :name },
    { label: "Active", value: ->(record) { record.active? ? "Active" : "Inactive" } }
  ].freeze
  FORM_FIELDS = [
    { key: :code, type: :text },
    { key: :name, type: :text },
    { key: :active, type: :select, collection: [["Active", true], ["Inactive", false]] }
  ].freeze
  DEFAULT_ATTRIBUTES = { active: true }.freeze
end
