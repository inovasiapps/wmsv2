# frozen_string_literal: true

class VehicleYard::DeliveryOrdersController < Transactions::CatalogController
  RESOURCE_CLASS = DeliveryOrder
  RESOURCE_LABEL = "Delivery Order"
  PAGE_SUBTITLE = "Vehicle & Yard / Outbound"
  PERMITTED_PARAMS = %i[delivery_order_no issue_date outbound_order_id status printed_by_id printed_at].freeze
  INDEX_COLUMNS = [
    { label: "Delivery Order No", key: :delivery_order_no },
    { label: "Outbound Order", value: ->(record) { record.outbound_order&.outbound_no || "-" } },
    { label: "Issue Date", value: ->(record) { record.issue_date&.strftime("%d %b %Y") || "-" } },
    { label: "Printed By", value: ->(record) { record.printed_by&.email || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :delivery_order_no, type: :text },
    { key: :issue_date, type: :date },
    { key: :outbound_order_id, label: "Outbound Order", type: :select, collection: -> { OutboundOrder.order(:outbound_no).pluck(:outbound_no, :id) }, prompt: "Select outbound order" },
    { key: :status, type: :select, collection: [%w[Draft draft], %w[Printed printed], %w[Released released]], prompt: "Select status" },
    { key: :printed_by_id, label: "Printed By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :printed_at, type: :datetime_local, label: "Printed At" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { issue_date: Date.current, status: "draft", printed_by_id: current_user&.id }
  }
end
