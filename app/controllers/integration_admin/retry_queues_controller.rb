# frozen_string_literal: true

class IntegrationAdmin::RetryQueuesController < Transactions::CatalogController
  RESOURCE_CLASS = RetryQueue
  RESOURCE_LABEL = "Retry Queue"
  PAGE_SUBTITLE = "Integration & Admin / Queue / Retry Center"
  PERMITTED_PARAMS = %i[retry_type source_module source_ref_id retry_count next_retry_at status].freeze
  INDEX_COLUMNS = [
    { label: "Retry Type", key: :retry_type },
    { label: "Source Module", key: :source_module },
    { label: "Source Ref", key: :source_ref_id },
    { label: "Retry Count", key: :retry_count },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :retry_type, type: :text },
    { key: :source_module, type: :text },
    { key: :source_ref_id, type: :number },
    { key: :retry_count, type: :number },
    { key: :next_retry_at, type: :datetime_local },
    { key: :status, type: :select, collection: [["Pending", "pending"], ["Retrying", "retrying"], ["Failed", "failed"], ["Completed", "completed"]], prompt: "Select status" }
  ].freeze
  DEFAULT_ATTRIBUTES = { status: "pending", retry_count: 0 }.freeze
end
