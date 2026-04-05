# frozen_string_literal: true

class IntegrationAdmin::ApiRequestLogsController < Transactions::CatalogController
  RESOURCE_CLASS = ApiRequestLog
  RESOURCE_LABEL = "API Request Log"
  PAGE_SUBTITLE = "Integration & Admin / API Logs"
  PERMITTED_PARAMS = %i[source_system endpoint request_method requested_at response_code request_payload response_body].freeze
  INDEX_COLUMNS = [
    { label: "Source System", key: :source_system },
    { label: "Endpoint", key: :endpoint },
    { label: "Method", key: :request_method },
    { label: "Response", key: :response_code },
    { label: "Requested At", value: ->(record) { record.requested_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :source_system, type: :text },
    { key: :endpoint, type: :text },
    { key: :request_method, type: :select, collection: [%w[GET GET], %w[POST POST], %w[PUT PUT], %w[PATCH PATCH]], prompt: "Select method" },
    { key: :requested_at, type: :datetime_local },
    { key: :response_code, type: :number },
    { key: :request_payload, type: :textarea },
    { key: :response_body, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda { { requested_at: Time.current, request_method: "POST" } }
end
