# frozen_string_literal: true

class IntegrationAdmin::IntegrationJobsController < Transactions::CatalogController
  RESOURCE_CLASS = IntegrationJob
  RESOURCE_LABEL = "Integration Job"
  PAGE_SUBTITLE = "Integration & Admin / Integration Monitor"
  PERMITTED_PARAMS = %i[integration_endpoint_id endpoint_id integration_type source_module payload_ref status retry_count next_retry_at request_payload response_payload].freeze
  INDEX_COLUMNS = [
    { label: "Endpoint", value: ->(record) { record.integration_endpoint&.name || "-" } },
    { label: "Type", value: ->(record) { record.integration_type.to_s.humanize } },
    { label: "Source Module", key: :source_module },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } },
    { label: "Retry", key: :retry_count }
  ].freeze
  FORM_FIELDS = [
    { key: :integration_endpoint_id, label: "Endpoint", type: :select, collection: -> { IntegrationEndpoint.order(:name).pluck(:name, :id) }, prompt: "Select endpoint" },
    { key: :integration_type, type: :text },
    { key: :source_module, type: :text },
    { key: :payload_ref, type: :text },
    { key: :status, type: :select, collection: [["Queued", "queued"], ["Processing", "processing"], ["Success", "success"], ["Failed", "failed"]], prompt: "Select status" },
    { key: :retry_count, type: :number },
    { key: :next_retry_at, type: :datetime_local },
    { key: :request_payload, type: :textarea },
    { key: :response_payload, type: :textarea }
  ].freeze
  ATTRIBUTE_NORMALIZER = lambda { |attrs|
    attrs[:endpoint_id] = attrs[:integration_endpoint_id] if attrs[:integration_endpoint_id].present?
    attrs
  }
  DEFAULT_ATTRIBUTES = { status: "queued", retry_count: 0 }.freeze
end
