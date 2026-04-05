class WmsKd::OperationsController < ModuleBaseController
  before_action :set_reference_data

  def stock_overview
    @page_title = "Stock Overview"
    @stock_rows = Inventory.includes(:part, :warehouse, :location).order(updated_at: :desc).limit(20).map do |inventory|
      {
        part_no: inventory.part&.part_no,
        part_name: inventory.part&.part_name,
        warehouse: inventory.warehouse&.name,
        location: inventory.location&.code,
        case_mark: inventory.case_mark_no,
        lot_no: inventory.lot_no,
        qty_available: inventory.qty_available,
        qty_hold: inventory.qty_blocked
      }
    end
    @inventory_status_options = [
      ["Available", "available"],
      ["Hold", "hold"],
      ["Blocked", "blocked"]
    ]
  end

  def stock_movement
    @page_title = "Stock Movement History"
    @movement_type_options = [
      ["Putaway", "putaway"],
      ["Transfer", "transfer"],
      ["Issue", "issue"],
      ["Adjustment", "adjustment"]
    ]
    @movement_rows = InventoryMovement.includes(:part, :source_location, :destination_location).order(movement_at: :desc).limit(20).map do |movement|
      {
        movement_date: movement.movement_at.strftime("%d/%m/%Y"),
        movement_no: movement.movement_no,
        part_no: movement.part&.part_no,
        movement_type: movement.movement_type.to_s.humanize,
        source: movement.source_location&.code || movement.source_warehouse&.code || "-",
        destination: movement.destination_location&.code || movement.destination_warehouse&.code || "-",
        qty: movement.qty
      }
    end
  end

  private

  def set_reference_data
    @warehouses = Warehouse.current.ordered.limit(10)
    @warehouse_options = @warehouses.map { |warehouse| [warehouse.name, warehouse.id] }
    @supplier_options = Supplier.order(:name).limit(20).pluck(:name, :id)
    @source_options = [
      ["TMS", "tms"],
      ["Manual", "manual"],
      ["API", "api"]
    ]
    @receipt_source_options = [
      ["Packing List", "packing_list"],
      ["Shipment", "shipment"],
      ["Manual", "manual"]
    ]
    @location_options = WarehouseLocation.order(:code).limit(20).pluck(:code, :code)
  end
end
