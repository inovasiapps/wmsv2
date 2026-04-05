# frozen_string_literal: true

class IntegrationAdmin::IntegrationEndpointsController < Transactions::CatalogController
  RESOURCE_CLASS = IntegrationEndpoint
  RESOURCE_LABEL = "Integration Endpoint"
  PAGE_SUBTITLE = "Integration & Admin / Integration Monitor"
  PERMITTED_PARAMS = %i[code name endpoint_type method url active].freeze
  INDEX_COLUMNS = [
    { label: "Code", key: :code },
    { label: "Name", key: :name },
    { label: "Type", value: ->(record) { record.endpoint_type.to_s.humanize } },
    { label: "Method", key: :method },
    { label: "Active", value: ->(record) { record.active? ? "Active" : "Inactive" } }
  ].freeze
  FORM_FIELDS = [
    { key: :code, type: :text },
    { key: :name, type: :text },
    { key: :endpoint_type, type: :select, collection: [["API", "api"], ["File", "file"], ["Queue", "queue"]], prompt: "Select type" },
    { key: :method, type: :select, collection: [%w[GET GET], %w[POST POST], %w[PUT PUT], %w[PATCH PATCH]], prompt: "Select method" },
    { key: :url, type: :text },
    { key: :active, type: :select, collection: [["Active", true], ["Inactive", false]] }
  ].freeze
  DEFAULT_ATTRIBUTES = { active: true, method: "POST", endpoint_type: "api" }.freeze
end
