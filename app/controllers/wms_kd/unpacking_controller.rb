# frozen_string_literal: true

class WmsKd::UnpackingController < ModuleBaseController
  def show
    authorize_module!("receipts", action_name)

    @page_title = "Unpacking"
    unpacking_items = ReceiptItem.includes(:receipt, :part, :qc_status)
                                 .where(unpack_required: true)
                                 .order(updated_at: :desc)
                                 .limit(100)

    unpacking_locations = StorageLocation.includes(:warehouse)
                                         .where(location_type: "unpacking")
                                         .ordered
                                         .limit(20)

    @summary_cards = [
      { label: "Unpack Items", value: unpacking_items.size },
      { label: "Pending QC", value: unpacking_items.count { |item| item.qc_status.blank? || item.qc_status.name.to_s.downcase != "pass" } },
      { label: "Unpacking Locations", value: unpacking_locations.size }
    ]

    @location_rows = unpacking_locations.map do |location|
      [
        location.warehouse&.name,
        location.code,
        location.name,
        location.capacity_qty,
        location.status.to_s.humanize
      ]
    end

    @item_rows = unpacking_items.map do |item|
      [
        item.receipt&.receipt_no,
        item.case_mark_no,
        item.part&.part_no,
        item.part&.part_name,
        item.received_qty,
        item.damaged_qty,
        item.qc_status&.name || "Pending",
        item.remarks
      ]
    end
  end
end
