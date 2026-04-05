# frozen_string_literal: true

class VehicleYard::BastkBatchesController < Transactions::CatalogController
  RESOURCE_CLASS = BastkBatch
  RESOURCE_LABEL = "BASTK"
  PAGE_SUBTITLE = "Vehicle & Yard / Outbound"
  PERMITTED_PARAMS = %i[bastk_batch_no outbound_order_id print_count printed_at printed_by_id].freeze
  INDEX_COLUMNS = [
    { label: "BASTK No", key: :bastk_batch_no },
    { label: "Outbound Order", value: ->(record) { record.outbound_order&.outbound_no || "-" } },
    { label: "Print Count", key: :print_count },
    { label: "Printed By", value: ->(record) { record.printed_by&.email || "-" } },
    { label: "Printed At", value: ->(record) { record.printed_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :bastk_batch_no, type: :text },
    { key: :outbound_order_id, label: "Outbound Order", type: :select, collection: -> { OutboundOrder.order(:outbound_no).pluck(:outbound_no, :id) }, prompt: "Select outbound order" },
    { key: :print_count, type: :number },
    { key: :printed_at, type: :datetime_local },
    { key: :printed_by_id, label: "Printed By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { print_count: 0, printed_by_id: current_user&.id }
  }
end
