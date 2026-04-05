# frozen_string_literal: true

class VehicleYard::ReportsController < ModuleBaseController
  before_action :authorize_reports!

  def center
    @page_title = "Reports Center"
    @page_subtitle = "Vehicle & Yard / Reports"
    @report_groups = [
      { title: "Inbound", items: [{ label: "Vehicle Inbound Report", path: vehicle_yard_vehicle_inbound_report_path }] },
      { title: "Yard", items: [{ label: "Yard Occupancy Report", path: vehicle_yard_yard_occupancy_report_path }, { label: "Vehicle Aging Report", path: vehicle_yard_vehicle_aging_report_path }] },
      { title: "Outbound", items: [{ label: "Outbound History per VIN", path: vehicle_yard_outbound_history_per_vin_report_path }] }
    ]
    render "reports/center"
  end

  def vehicle_inbound_report
    @page_title = "Vehicle Inbound Report"
    @page_subtitle = "Vehicle & Yard / Reports"
    records = VehicleInbound.includes(:vehicle, :target_yard_area, :verified_by).order(inbound_date: :desc).limit(100)
    @summary_cards = [
      { label: "Total Inbound", value: records.size },
      { label: "Verified", value: records.count(&:verified_by_id) },
      { label: "Draft", value: records.count { |r| r.status == "draft" } }
    ]
    @columns = ["Inbound No", "Date", "VIN", "Yard Area", "Source", "Status"]
    @rows = records.map { |r| [r.inbound_no, format_time(r.inbound_date), r.vehicle&.vin, r.target_yard_area&.name, r.inbound_source.to_s.humanize, r.status.to_s.humanize] }
    render "reports/table"
  end

  def yard_occupancy_report
    @page_title = "Yard Occupancy Report"
    @page_subtitle = "Vehicle & Yard / Reports"
    slots = YardSlot.includes(yard_zone: :yard).ordered.limit(200)
    @summary_cards = [
      { label: "Total Slots", value: slots.size },
      { label: "Occupied", value: slots.count { |s| s.occupancy_status == "occupied" } },
      { label: "Empty", value: slots.count { |s| s.occupancy_status == "empty" } }
    ]
    @columns = ["Yard", "Zone", "Slot", "Row", "Column", "Occupancy", "Status"]
    @rows = slots.map { |s| [s.yard_zone&.yard&.name, s.yard_zone&.name, s.slot_code || s.code, s.row_no, s.column_no, s.occupancy_status.to_s.humanize, s.status.to_s.humanize] }
    render "reports/table"
  end

  def vehicle_aging_report
    @page_title = "Vehicle Aging Report"
    @page_subtitle = "Vehicle & Yard / Reports"
    vehicles = Vehicle.includes(:current_status, :current_yard_slot).order(created_at: :asc).limit(100)
    @summary_cards = [
      { label: "Total Vehicles", value: vehicles.size },
      { label: "Over 30 Days", value: vehicles.count { |v| vehicle_age_days(v) > 30 } },
      { label: "Over 60 Days", value: vehicles.count { |v| vehicle_age_days(v) > 60 } }
    ]
    @columns = ["VIN", "Model", "Variant", "Current Status", "Current Slot", "Age (Days)"]
    @rows = vehicles.map { |v| [v.vin, v.vehicle_model&.name || v.vehicle_model&.display_name, v.vehicle_variant&.name || v.vehicle_variant&.variant_name, v.current_status&.name, v.current_yard_slot&.slot_code || v.current_yard_slot&.code, vehicle_age_days(v)] }
    render "reports/table"
  end

  def outbound_history_per_vin
    @page_title = "Outbound History per VIN"
    @page_subtitle = "Vehicle & Yard / Reports"
    items = OutboundOrderItem.includes(:vehicle, :outbound_order).order(updated_at: :desc).limit(100)
    @summary_cards = [
      { label: "Outbound Lines", value: items.size },
      { label: "Loaded", value: items.count { |i| i.load_status == "loaded" } },
      { label: "Dispatched", value: items.count { |i| i.outbound_status == "dispatched" } }
    ]
    @columns = ["VIN", "Outbound No", "Sequence", "Pick Status", "Load Status", "Outbound Status"]
    @rows = items.map { |i| [i.vin, i.outbound_order&.outbound_no, i.sequence_no, i.pick_status.to_s.humanize, i.load_status.to_s.humanize, i.outbound_status.to_s.humanize] }
    render "reports/table"
  end

  private

  def authorize_reports!
    authorize_module!("reports", action_name)
  end

  def format_time(value)
    value&.strftime("%d %b %Y %H:%M") || "-"
  end

  def vehicle_age_days(vehicle)
    ((Time.current.to_date - vehicle.created_at.to_date)).to_i
  end
end
