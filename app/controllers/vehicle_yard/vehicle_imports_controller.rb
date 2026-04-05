# frozen_string_literal: true

class VehicleYard::VehicleImportsController < Transactions::CatalogController
  RESOURCE_CLASS = VehicleImport
  RESOURCE_LABEL = "Vehicle Import"
  PAGE_SUBTITLE = "Vehicle & Yard / Vehicle Inbound"
  PERMITTED_PARAMS = %i[batch_no import_date source_system status total_rows success_rows failed_rows imported_by_id].freeze
  INDEX_COLUMNS = [
    { label: "Batch No", key: :batch_no },
    { label: "Source", key: :source_system },
    { label: "Import Date", value: ->(record) { record.import_date&.strftime("%d %b %Y") || "-" } },
    { label: "Rows", value: ->(record) { "#{record.success_rows}/#{record.total_rows}" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :batch_no, type: :text },
    { key: :import_date, type: :date },
    { key: :source_system, type: :select, collection: [%w[Hyvision hyvision], %w[Manual manual], %w[API api]], prompt: "Select source" },
    { key: :status, type: :select, collection: [%w[Processing processing], %w[Completed completed], %w[Failed failed]], prompt: "Select status" },
    { key: :total_rows, type: :number },
    { key: :success_rows, type: :number },
    { key: :failed_rows, type: :number },
    { key: :imported_by_id, label: "Imported By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { import_date: Date.current, source_system: "hyvision", status: "processing", imported_by_id: current_user&.id, total_rows: 0, success_rows: 0, failed_rows: 0 }
  }
end
