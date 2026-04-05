# frozen_string_literal: true

class WmsKd::QcInspectionsController < Transactions::CatalogController
  RESOURCE_CLASS = QcInspection
  RESOURCE_LABEL = "QC Inspection"
  PAGE_SUBTITLE = "WMS KD / Inbound"
  PERMITTED_PARAMS = %i[uuid qc_no inspection_date receipt_id inspector_id result status remarks].freeze
  INDEX_COLUMNS = [
    { label: "QC No", key: :qc_no },
    { label: "Receipt", value: ->(record) { record.receipt&.receipt_no || "-" } },
    { label: "Inspector", value: ->(record) { record.inspector&.email || "-" } },
    { label: "Result", value: ->(record) { record.result.to_s.humanize } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :qc_no, type: :text },
    { key: :inspection_date, type: :datetime_local },
    { key: :receipt_id, label: "Receipt", type: :select, collection: -> { Receipt.order(:receipt_no).pluck(:receipt_no, :id) }, prompt: "Select receipt" },
    { key: :inspector_id, label: "Inspector", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select inspector" },
    { key: :result, type: :select, collection: [%w[Pending pending], %w[Pass pass], %w[Reject reject]], prompt: "Select result" },
    { key: :status, type: :select, collection: [%w[Draft draft], %w[Submitted submitted], %w[Completed completed]], prompt: "Select status" },
    { key: :remarks, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { inspection_date: Time.current, inspector_id: current_user&.id, result: "pending", status: "draft" }
  }
end
