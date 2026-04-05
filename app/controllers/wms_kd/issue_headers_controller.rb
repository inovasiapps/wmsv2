# frozen_string_literal: true

class WmsKd::IssueHeadersController < Transactions::CatalogController
  RESOURCE_CLASS = IssueHeader
  RESOURCE_LABEL = "Issue to Production"
  PAGE_SUBTITLE = "WMS KD / Production Supply"
  PERMITTED_PARAMS = %i[issue_no issue_date issue_type production_line_id issued_by_id reference_no status].freeze
  INDEX_COLUMNS = [
    { label: "Issue No", key: :issue_no },
    { label: "Production Line", value: ->(record) { record.production_line&.name || "-" } },
    { label: "Issue Type", value: ->(record) { record.issue_type.to_s.humanize } },
    { label: "Reference No", key: :reference_no },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :issue_no, type: :text },
    { key: :issue_date, type: :datetime_local },
    { key: :issue_type, type: :select, collection: [["Normal", "normal"], ["Urgent", "urgent"], ["Replacement", "replacement"]], prompt: "Select type" },
    { key: :production_line_id, label: "Production Line", type: :select, collection: -> { ProductionLine.order(:name).pluck(:name, :id) }, prompt: "Select line" },
    { key: :issued_by_id, label: "Issued By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :reference_no, type: :text },
    { key: :status, type: :select, collection: [["Draft", "draft"], ["Released", "released"], ["Issued", "issued"], ["Completed", "completed"]], prompt: "Select status" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { issue_date: Time.current, issued_by_id: current_user&.id, issue_type: "normal", status: "draft" }
  }
end
