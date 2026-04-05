# frozen_string_literal: true

class IntegrationAdmin::AuditLogsController < Transactions::CatalogController
  RESOURCE_CLASS = AuditLog
  RESOURCE_LABEL = "Audit Trail"
  PAGE_SUBTITLE = "Integration & Admin"
  PERMITTED_PARAMS = %i[action auditable_type auditable_id user_id ip_address user_agent old_values_json new_values_json].freeze
  INDEX_COLUMNS = [
    { label: "Action", key: :action },
    { label: "Auditable Type", key: :auditable_type },
    { label: "Auditable ID", key: :auditable_id },
    { label: "User", value: ->(record) { record.user&.email || "-" } },
    { label: "Created At", value: ->(record) { record.created_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :action, type: :text },
    { key: :auditable_type, type: :text },
    { key: :auditable_id, type: :number },
    { key: :user_id, label: "User", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :ip_address, type: :text },
    { key: :user_agent, type: :textarea },
    { key: :old_values_json, type: :textarea, label: "Old Values JSON" },
    { key: :new_values_json, type: :textarea, label: "New Values JSON" }
  ].freeze
end
