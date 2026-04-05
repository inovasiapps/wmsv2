# frozen_string_literal: true

class SupplierPortal::CarrierConfirmationsController < Transactions::CatalogController
  RESOURCE_CLASS = CarrierConfirmation
  RESOURCE_LABEL = "Carrier Confirmation"
  PAGE_SUBTITLE = "Supplier Portal"
  PERMITTED_PARAMS = %i[outbound_order_id carrier_id confirm_status confirmed_at note].freeze
  INDEX_COLUMNS = [
    { label: "Outbound Order", value: ->(record) { record.outbound_order&.outbound_no || "-" } },
    { label: "Carrier", value: ->(record) { record.carrier&.name || "-" } },
    { label: "Confirm Status", value: ->(record) { record.confirm_status.to_s.humanize } },
    { label: "Confirmed At", value: ->(record) { record.confirmed_at&.strftime("%d %b %Y %H:%M") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :outbound_order_id, label: "Outbound Order", type: :select, collection: -> { OutboundOrder.order(:outbound_no).pluck(:outbound_no, :id) }, prompt: "Select outbound order" },
    { key: :carrier_id, label: "Carrier", type: :select, collection: -> { CarCarrier.order(:name).pluck(:name, :id) }, prompt: "Select carrier" },
    { key: :confirm_status, type: :select, collection: [["Pending", "pending"], ["Confirmed", "confirmed"], ["Rejected", "rejected"]], prompt: "Select status" },
    { key: :confirmed_at, type: :datetime_local },
    { key: :note, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { confirm_status: "pending" }
  }
end
