# frozen_string_literal: true

class MasterData::QcStatusesController < MasterData::CatalogController
  RESOURCE_CLASS = QcStatus
  RESOURCE_LABEL = "QC Status"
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
