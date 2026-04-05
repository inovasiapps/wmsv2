# frozen_string_literal: true

class WmsKd::PickingListsController < Transactions::CatalogController
  RESOURCE_CLASS = PickingList
  RESOURCE_LABEL = "Picking List"
  PAGE_SUBTITLE = "WMS KD / Production Supply"
  PERMITTED_PARAMS = %i[picking_no picking_date warehouse_id kitting_order_id created_by_id status].freeze
  INDEX_COLUMNS = [
    { label: "Picking No", key: :picking_no },
    { label: "Warehouse", value: ->(record) { record.warehouse&.name || "-" } },
    { label: "Kitting Order", value: ->(record) { record.kitting_order&.kitting_no || "-" } },
    { label: "Picking Date", value: ->(record) { record.picking_date&.strftime("%d %b %Y %H:%M") || "-" } },
    { label: "Status", value: ->(record) { record.status.to_s.humanize } }
  ].freeze
  FORM_FIELDS = [
    { key: :picking_no, type: :text },
    { key: :picking_date, type: :datetime_local },
    { key: :warehouse_id, label: "Warehouse", type: :select, collection: -> { Warehouse.order(:name).pluck(:name, :id) }, prompt: "Select warehouse" },
    { key: :kitting_order_id, label: "Kitting Order", type: :select, collection: -> { KittingOrder.order(:kitting_no).pluck(:kitting_no, :id) }, prompt: "Select kitting order" },
    { key: :created_by_id, label: "Created By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :status, type: :select, collection: [["Draft", "draft"], ["Released", "released"], ["Picking", "picking"], ["Completed", "completed"]], prompt: "Select status" }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda {
    { picking_date: Time.current, created_by_id: current_user&.id, status: "draft" }
  }
end
