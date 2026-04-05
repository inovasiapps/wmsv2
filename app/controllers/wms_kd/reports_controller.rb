# frozen_string_literal: true

class WmsKd::ReportsController < ModuleBaseController
  before_action :authorize_reports!

  def center
    @page_title = "Reports Center"
    @page_subtitle = "WMS KD / Reports"
    @report_groups = [
      { title: "Inbound", items: [{ label: "Receiving Report", path: wms_kd_receiving_report_path }, { label: "Putaway Report", path: wms_kd_putaway_report_path }] },
      { title: "Inventory", items: [{ label: "Stock by Location", path: wms_kd_stock_by_location_report_path }, { label: "Stock Movement Report", path: wms_kd_stock_movement_report_path }, { label: "Stock Aging", path: wms_kd_stock_aging_report_path }] },
      { title: "Control", items: [{ label: "Cycle Count Variance", path: wms_kd_cycle_count_variance_report_path }] }
    ]
    render "reports/center"
  end

  def receiving_report
    @page_title = "Receiving Report"
    @page_subtitle = "WMS KD / Reports"
    receipts = Receipt.includes(:warehouse, :supplier).order(receipt_date: :desc).limit(50)
    @summary_cards = [
      { label: "Total Receipts", value: receipts.size },
      { label: "Completed", value: receipts.count { |r| r.status == "completed" } },
      { label: "QC Pending", value: receipts.count { |r| r.status == "qc_pending" } }
    ]
    @columns = ["Receipt No", "Date", "Warehouse", "Supplier", "Type", "Status"]
    @rows = receipts.map { |r| [r.receipt_no, format_date(r.receipt_date), r.warehouse&.name, r.supplier&.name, r.receipt_type.to_s.humanize, r.status.to_s.humanize] }
    render "reports/table"
  end

  def putaway_report
    @page_title = "Putaway Report"
    @page_subtitle = "WMS KD / Reports"
    putaways = Putaway.includes(:warehouse, :performed_by).order(putaway_date: :desc).limit(50)
    @summary_cards = [
      { label: "Total Putaway", value: putaways.size },
      { label: "Completed", value: putaways.count { |p| p.status == "completed" } },
      { label: "In Progress", value: putaways.count { |p| p.status == "in_progress" } }
    ]
    @columns = ["Putaway No", "Date", "Warehouse", "Performed By", "Status"]
    @rows = putaways.map { |p| [p.putaway_no, format_time(p.putaway_date), p.warehouse&.name, p.performed_by&.email, p.status.to_s.humanize] }
    render "reports/table"
  end

  def stock_by_location
    @page_title = "Stock by Location"
    @page_subtitle = "WMS KD / Reports"
    inventories = Inventory.includes(:part, :location, :warehouse).order("warehouses.name ASC").limit(100)
    @summary_cards = [
      { label: "Total SKU", value: inventories.select(&:part_id).map(&:part_id).uniq.size },
      { label: "Locations", value: inventories.select(&:location_id).map(&:location_id).uniq.size },
      { label: "Qty On Hand", value: inventories.sum(&:qty_on_hand) }
    ]
    @columns = ["Warehouse", "Location", "Part No", "Part Name", "Case Mark", "Qty On Hand", "Qty Available"]
    @rows = inventories.map { |i| [i.warehouse&.name, i.location&.code, i.part&.part_no, i.part&.part_name, i.case_mark_no, i.qty_on_hand, i.qty_available] }
    render "reports/table"
  end

  def stock_movement_report
    @page_title = "Stock Movement Report"
    @page_subtitle = "WMS KD / Reports"
    movements = InventoryMovement.includes(:part, :source_location, :destination_location).order(movement_at: :desc).limit(100)
    @summary_cards = [
      { label: "Total Movements", value: movements.size },
      { label: "Movement Types", value: movements.map(&:movement_type).compact.uniq.size },
      { label: "Total Qty", value: movements.sum(&:qty) }
    ]
    @columns = ["Movement No", "Date", "Part No", "Type", "Source", "Destination", "Qty"]
    @rows = movements.map { |m| [m.movement_no, format_time(m.movement_at), m.part&.part_no, m.movement_type.to_s.humanize, m.source_location&.code || m.source_warehouse&.code, m.destination_location&.code || m.destination_warehouse&.code, m.qty] }
    render "reports/table"
  end

  def stock_aging
    @page_title = "Stock Aging"
    @page_subtitle = "WMS KD / Reports"
    inventories = Inventory.includes(:part, :location).order(received_at: :asc).limit(100)
    @summary_cards = [
      { label: "Aged Items", value: inventories.count { |i| age_days(i) > 30 } },
      { label: "Over 60 Days", value: inventories.count { |i| age_days(i) > 60 } },
      { label: "Total Rows", value: inventories.size }
    ]
    @columns = ["Part No", "Part Name", "Location", "Received At", "Age (Days)", "Qty On Hand"]
    @rows = inventories.map { |i| [i.part&.part_no, i.part&.part_name, i.location&.code, format_time(i.received_at), age_days(i), i.qty_on_hand] }
    render "reports/table"
  end

  def cycle_count_variance
    @page_title = "Cycle Count Variance"
    @page_subtitle = "WMS KD / Reports"
    items = CycleCountItem.includes(:cycle_count, :inventory).order(created_at: :desc).limit(100)
    @summary_cards = [
      { label: "Total Counted", value: items.size },
      { label: "Variance Rows", value: items.count { |item| item.variance_qty.to_d != 0 } },
      { label: "Absolute Variance", value: items.sum { |item| item.variance_qty.to_d.abs } }
    ]
    @columns = ["Count No", "Part", "Location", "System Qty", "Counted Qty", "Variance Qty", "Status"]
    @rows = items.map { |item| [item.cycle_count&.count_no, item.inventory&.part&.part_no, item.inventory&.location&.code, item.system_qty, item.counted_qty || item.count_qty, item.variance_qty, item.status.to_s.humanize] }
    render "reports/table"
  end

  def stock_take_variance
    @page_title = "Stock Take Variance"
    @page_subtitle = "WMS KD / Reports"
    items = StockOpnameItem.includes(:stock_opname, inventory: [ :part, :location ]).order(created_at: :desc).limit(100)
    @summary_cards = [
      { label: "Total Counted", value: items.size },
      { label: "Variance Rows", value: items.count { |item| item.variance_qty.to_d != 0 } },
      { label: "Absolute Variance", value: items.sum { |item| item.variance_qty.to_d.abs } }
    ]
    @columns = ["Opname No", "Part", "Location", "System Qty", "Final Qty", "Variance Qty", "Status"]
    @rows = items.map do |item|
      [
        item.stock_opname&.opname_no,
        item.inventory&.part&.part_no,
        item.inventory&.location&.code,
        item.system_qty,
        item.final_qty || item.count_qty_2 || item.count_qty_1,
        item.variance_qty,
        item.status.to_s.humanize
      ]
    end
    render "reports/table"
  end

  private

  def authorize_reports!
    authorize_module!("reports", action_name)
  end

  def format_date(value)
    value&.strftime("%d %b %Y") || "-"
  end

  def format_time(value)
    value&.strftime("%d %b %Y %H:%M") || "-"
  end

  def age_days(inventory)
    return 0 if inventory.received_at.blank?

    ((Time.current.to_date - inventory.received_at.to_date)).to_i
  end
end
