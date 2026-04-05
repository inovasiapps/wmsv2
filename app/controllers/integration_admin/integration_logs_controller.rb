# frozen_string_literal: true

class IntegrationAdmin::IntegrationLogsController < Transactions::CatalogController
  RESOURCE_CLASS = IntegrationLog
  RESOURCE_LABEL = "Integration Log"
  PAGE_SUBTITLE = "Integration & Admin / Integration Monitor"
  PERMITTED_PARAMS = %i[integration_job_id log_type log_message logged_at].freeze
  INDEX_COLUMNS = [
    { label: "Job", value: ->(record) { record.integration_job_id } },
    { label: "Log Type", key: :log_type },
    { label: "Logged At", value: ->(record) { record.logged_at&.strftime("%d %b %Y %H:%M") || "-" } },
    { label: "Message", key: :log_message }
  ].freeze
  FORM_FIELDS = [
    { key: :integration_job_id, label: "Integration Job", type: :select, collection: -> { IntegrationJob.order(:id).pluck(:payload_ref, :id) }, prompt: "Select job" },
    { key: :log_type, type: :select, collection: [["Info", "info"], ["Warning", "warning"], ["Error", "error"]], prompt: "Select type" },
    { key: :logged_at, type: :datetime_local },
    { key: :log_message, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda { { logged_at: Time.current, log_type: "info" } }
end
