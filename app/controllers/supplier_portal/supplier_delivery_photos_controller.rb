# frozen_string_literal: true

class SupplierPortal::SupplierDeliveryPhotosController < Transactions::CatalogController
  RESOURCE_CLASS = SupplierDeliveryPhoto
  RESOURCE_LABEL = "Delivery Photo"
  PAGE_SUBTITLE = "Supplier Portal"
  PERMITTED_PARAMS = %i[supplier_delivery_update_id photo_type attachment_id].freeze
  INDEX_COLUMNS = [
    { label: "Delivery Update", value: ->(record) { record.supplier_delivery_update&.delivery_update_no || "-" } },
    { label: "Photo Type", key: :photo_type },
    { label: "Attachment ID", key: :attachment_id }
  ].freeze
  FORM_FIELDS = [
    { key: :supplier_delivery_update_id, label: "Delivery Update", type: :select, collection: -> { SupplierDeliveryUpdate.order(:delivery_update_no).pluck(:delivery_update_no, :id) }, prompt: "Select delivery update" },
    { key: :photo_type, type: :select, collection: [["Pickup", "pickup"], ["Transit", "transit"], ["Arrival", "arrival"], ["Proof of Delivery", "pod"]], prompt: "Select photo type" },
    { key: :attachment_id, type: :number, label: "Attachment ID" }
  ].freeze
end
