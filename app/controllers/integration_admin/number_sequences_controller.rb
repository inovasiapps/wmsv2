# frozen_string_literal: true

class IntegrationAdmin::NumberSequencesController < Transactions::CatalogController
  RESOURCE_CLASS = NumberSequence
  RESOURCE_LABEL = "Numbering Rule"
  PAGE_SUBTITLE = "Integration & Admin"
  PERMITTED_PARAMS = %i[module_code prefix plant_code period_type reset_rule current_value active].freeze
  INDEX_COLUMNS = [
    { label: "Module", key: :module_code },
    { label: "Prefix", key: :prefix },
    { label: "Plant", key: :plant_code },
    { label: "Current Value", key: :current_value },
    { label: "Active", value: ->(record) { record.active? ? "Active" : "Inactive" } }
  ].freeze
  FORM_FIELDS = [
    { key: :module_code, type: :text },
    { key: :prefix, type: :text },
    { key: :plant_code, type: :text },
    { key: :period_type, type: :select, collection: [["Yearly", "yearly"], ["Monthly", "monthly"], ["Daily", "daily"]], prompt: "Select period" },
    { key: :reset_rule, type: :select, collection: [["Yearly", "yearly"], ["Monthly", "monthly"], ["Never", "never"]], prompt: "Select reset rule" },
    { key: :current_value, type: :number },
    { key: :active, type: :select, collection: [["Active", true], ["Inactive", false]] }
  ].freeze
  DEFAULT_ATTRIBUTES = { active: true, current_value: 0, period_type: "yearly", reset_rule: "yearly" }.freeze
end
