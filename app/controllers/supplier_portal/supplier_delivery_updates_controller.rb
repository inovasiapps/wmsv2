# frozen_string_literal: true

class SupplierPortal::SupplierDeliveryUpdatesController < Transactions::CatalogController
  RESOURCE_CLASS = SupplierDeliveryUpdate
  RESOURCE_LABEL = "Delivery Tracking"
  PAGE_SUBTITLE = "Supplier Portal"
  PERMITTED_PARAMS = %i[delivery_update_no delivery_no carrier_id outbound_order_id delivery_order_id pickup_date receiving_date status final_submit_flag final_submitted_flag updated_by_id submitted_by].freeze
  INDEX_COLUMNS = [
    { label: "Delivery Update No", key: :delivery_update_no },
    { label: "Carrier", value: ->(record) { record.carrier&.name || "-" } },
    { label: "Outbound Order", value: ->(record) { record.outbound_order&.outbound_no || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } },
    { label: "Pickup Date", value: ->(record) { record.pickup_date&.strftime("%d %b %Y") || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :delivery_update_no, type: :text },
    { key: :delivery_no, type: :text },
    { key: :carrier_id, label: "Carrier", type: :select, collection: -> { CarCarrier.order(:name).pluck(:name, :id) }, prompt: "Select carrier" },
    { key: :outbound_order_id, label: "Outbound Order", type: :select, collection: -> { OutboundOrder.order(:outbound_no).pluck(:outbound_no, :id) }, prompt: "Select outbound order" },
    { key: :delivery_order_id, label: "Delivery Order", type: :select, collection: -> { DeliveryOrder.order(:delivery_order_no).pluck(:delivery_order_no, :id) }, prompt: "Select delivery order" },
    { key: :pickup_date, type: :date },
    { key: :receiving_date, type: :date },
    { key: :status, type: :select, collection: [["On Delivery", "on_delivery"], ["Delivered", "delivered"], ["Delayed", "delayed"]], prompt: "Select status" },
    { key: :final_submit_flag, label: "Final Submit", type: :select, collection: [["Yes", true], ["No", false]] },
    { key: :updated_by_id, label: "Updated By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { status: "on_delivery", final_submit_flag: false, final_submitted_flag: false, updated_by_id: current_user&.id, submitted_by: current_user&.id }
  }
end
