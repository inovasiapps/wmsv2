# frozen_string_literal: true

DEFAULT_ADMIN_EMAIL = "admin@example.com"

SYSTEM_ROLES = [
  {
    name: "Super Admin",
    code: "super_admin",
    description: "Full access to the active administration modules"
  },
  {
    name: "Administrator",
    code: "administrator",
    description: "Administrative access to the active administration modules"
  }
].freeze

MENU_TREE = [
  {
    label: "Dashboard",
    path: "/home",
    icon: "ti ti-layout-dashboard",
    resource: "dashboard"
  },
  {
    label: "WMS KD",
    icon: "ti ti-package",
    children: [
      { label: "Dashboard", path: "/home", icon: "ti ti-layout-dashboard", resource: "dashboard" },
      {
        label: "Master Data",
        icon: "ti ti-database",
        children: [
          { label: "Part Categories", path: "/master-data/part-categories", icon: "ti ti-category-2", resource: "part_categories" },
          { label: "UOMs", path: "/master-data/uoms", icon: "ti ti-ruler-measure", resource: "uoms" },
          { label: "Suppliers", path: "/master-data/suppliers", icon: "ti ti-building-factory", resource: "suppliers" },
          { label: "Packaging Types", path: "/master-data/packaging-types", icon: "ti ti-package", resource: "packaging_types" },
          { label: "Parts", path: "/master-data/parts", icon: "ti ti-components", resource: "parts" },
          { label: "Part Supplier Maps", path: "/master-data/part-supplier-maps", icon: "ti ti-git-branch", resource: "part_supplier_maps" },
          { label: "Warehouses", path: "/master-data/warehouses", icon: "ti ti-building-warehouse", resource: "warehouses" },
          { label: "Warehouse Areas", path: "/master-data/warehouse-areas", icon: "ti ti-stack-2", resource: "warehouse_areas" },
          { label: "Warehouse Zones", path: "/master-data/warehouse-zones", icon: "ti ti-layout-kanban", resource: "warehouse_zones" },
          { label: "Storage Locations", path: "/master-data/storage-locations", icon: "ti ti-map-2", resource: "storage_locations" },
          { label: "Inventory Statuses", path: "/master-data/inventory-statuses", icon: "ti ti-clipboard-list", resource: "inventory_statuses" },
          { label: "QC Statuses", path: "/master-data/qc-statuses", icon: "ti ti-clipboard-check", resource: "qc_statuses" },
          { label: "Production Lines", path: "/master-data/production-lines", icon: "ti ti-building-warehouse", resource: "production_lines" },
          { label: "Reason Codes", path: "/master-data/reason-codes", icon: "ti ti-message-2-code", resource: "reason_codes" }
        ]
      },
      {
        label: "Shipment & Packing",
        icon: "ti ti-package-import",
        children: [
          { label: "Shipment Intake", path: "/wms-kd/shipment-packing/shipment-intake", icon: "ti ti-ship", resource: "shipments" },
          { label: "Packing List Import", path: "/wms-kd/shipment-packing/packing-list-import", icon: "ti ti-file-upload" },
          { label: "Packing List Validation", path: "/wms-kd/shipment-packing/packing-list-validation", icon: "ti ti-checklist", resource: "packing_list_validations" }
        ]
      },
      {
        label: "Inbound",
        icon: "ti ti-login-2",
        children: [
          { label: "Receiving", path: "/wms-kd/inbound/receiving", icon: "ti ti-inbox" },
          { label: "QC Check", path: "/wms-kd/inbound/qc-check", icon: "ti ti-clipboard-check", resource: "qc_inspections" },
          { label: "Putaway", path: "/wms-kd/inbound/putaway", icon: "ti ti-arrow-forward-up", resource: "putaways" },
          { label: "Unpacking", path: "/wms-kd/inbound/unpacking", icon: "ti ti-package-off", resource: "receipts" }
        ]
      },
      {
        label: "Inventory",
        icon: "ti ti-archive",
        children: [
          { label: "Stock Overview", path: "/wms-kd/inventory/stock-overview", icon: "ti ti-box-multiple" },
          { label: "Stock Movement", path: "/wms-kd/inventory/stock-movement", icon: "ti ti-arrows-transfer-up-down" },
          { label: "Transfer", path: "/wms-kd/inventory/transfer", icon: "ti ti-switch-3", resource: "transfers" },
          { label: "Stock Adjustment", path: "/wms-kd/inventory/stock-adjustment", icon: "ti ti-adjustments", resource: "stock_adjustments" },
          { label: "Shortage Monitor", path: "/wms-kd/inventory/shortage-monitor", icon: "ti ti-alert-circle", resource: "shortages" },
          { label: "Traceability", path: "/wms-kd/inventory/traceability", icon: "ti ti-scan", resource: "part_trace_logs" }
        ]
      },
      {
        label: "Inventory Control",
        icon: "ti ti-shield-check",
        children: [
          { label: "Cycle Count", path: "/wms-kd/inventory-control/cycle-count", icon: "ti ti-list-numbers", resource: "cycle_counts" },
          { label: "Stock Opname", path: "/wms-kd/inventory-control/stock-opname", icon: "ti ti-clipboard-text", resource: "stock_opnames" },
          { label: "Stock Take Variance", path: "/wms-kd/reports/stock-take-variance", icon: "ti ti-scale", resource: "reports" }
        ]
      },
      {
        label: "Production Supply",
        icon: "ti ti-forklift",
        children: [
          { label: "Kitting Orders", path: "/wms-kd/production-supply/kitting-orders", icon: "ti ti-package-export", resource: "kitting_orders" },
          { label: "Picking Lists", path: "/wms-kd/production-supply/picking-lists", icon: "ti ti-list-check", resource: "picking_lists" },
          { label: "Issue to Production", path: "/wms-kd/production-supply/issue-to-production", icon: "ti ti-arrow-big-right-lines", resource: "issue_headers" },
          { label: "Production Returns", path: "/wms-kd/production-supply/production-returns", icon: "ti ti-arrow-back-up", resource: "production_returns" }
        ]
      },
      {
        label: "Reports",
        icon: "ti ti-report-analytics",
        children: [
          { label: "Reports Center", path: "/wms-kd/reports/center", icon: "ti ti-report", resource: "reports" },
          { label: "Receiving Report", path: "/wms-kd/reports/receiving-report", icon: "ti ti-file-description", resource: "reports" },
          { label: "Putaway Report", path: "/wms-kd/reports/putaway-report", icon: "ti ti-file-description", resource: "reports" },
          { label: "Stock by Location", path: "/wms-kd/reports/stock-by-location", icon: "ti ti-file-description", resource: "reports" },
          { label: "Stock Movement Report", path: "/wms-kd/reports/stock-movement-report", icon: "ti ti-file-description", resource: "reports" },
          { label: "Stock Aging", path: "/wms-kd/reports/stock-aging", icon: "ti ti-file-description", resource: "reports" },
          { label: "Cycle Count Variance", path: "/wms-kd/reports/cycle-count-variance", icon: "ti ti-file-description", resource: "reports" }
        ]
      }
    ]
  },
  {
    label: "Vehicle & Yard",
    icon: "ti ti-car",
    children: [
      { label: "Dashboard", path: "/home", icon: "ti ti-layout-dashboard", resource: "dashboard" },
      {
        label: "Master Data",
        icon: "ti ti-settings-cog",
        children: [
          { label: "Vehicle Models", path: "/master-data/vehicle-models", icon: "ti ti-car-garage", resource: "vehicle_models" },
          { label: "Vehicle Variants", path: "/master-data/vehicle-variants", icon: "ti ti-category", resource: "vehicle_variants" },
          { label: "Vehicle Colors", path: "/master-data/vehicle-colors", icon: "ti ti-palette", resource: "vehicle_colors" },
          { label: "Vehicle Statuses", path: "/master-data/vehicle-statuses", icon: "ti ti-badge", resource: "vehicle_statuses" },
          { label: "Hold Reasons", path: "/master-data/hold-reasons", icon: "ti ti-hand-stop", resource: "hold_reasons" },
          { label: "Damage Types", path: "/master-data/damage-types", icon: "ti ti-alert-triangle", resource: "damage_types" },
          { label: "Inspection Templates", path: "/master-data/inspection-templates", icon: "ti ti-template", resource: "inspection_templates" },
          { label: "Inspection Template Items", path: "/master-data/inspection-template-items", icon: "ti ti-list-details", resource: "inspection_template_items" },
          { label: "Dealers", path: "/master-data/dealers", icon: "ti ti-building-store", resource: "dealers" },
          { label: "Car Carriers", path: "/master-data/car-carriers", icon: "ti ti-truck-delivery", resource: "car_carriers" },
          { label: "Towing Companies", path: "/master-data/towing-companies", icon: "ti ti-truck-loading", resource: "towing_companies" },
          { label: "Destinations", path: "/master-data/destinations", icon: "ti ti-map-pin-share", resource: "destinations" },
          { label: "RFID Tags", path: "/master-data/rfid-tags", icon: "ti ti-broadcast", resource: "rfid_tags" }
        ]
      },
      {
        label: "Vehicle Inbound",
        icon: "ti ti-car-crane",
        children: [
          { label: "Import VIN from Hyvision", path: "/vehicle-yard/vehicle-inbound/import-vin", icon: "ti ti-download", resource: "vehicle_imports" },
          { label: "VIN Verification & RFID Binding", path: "/vehicle-yard/vehicle-inbound/vin-verification-rfid-binding", icon: "ti ti-scan", resource: "vin_rfid_bindings" },
          { label: "Vehicle Handover", path: "/vehicle-yard/vehicle-inbound/vehicle-handover", icon: "ti ti-hand-click", resource: "vehicle_handovers" }
        ]
      },
      {
        label: "Yard Operations",
        icon: "ti ti-route-square",
        children: [
          { label: "Yard Areas", path: "/master-data/yard-areas", icon: "ti ti-map", resource: "yard_areas" },
          { label: "Yards", path: "/master-data/yards", icon: "ti ti-map-pin", resource: "yards" },
          { label: "Yard Zones", path: "/master-data/yard-zones", icon: "ti ti-grid-dots", resource: "yard_zones" },
          { label: "Yard Slots", path: "/master-data/yard-slots", icon: "ti ti-layout-grid", resource: "yard_slots" },
          { label: "Yard Rules", path: "/master-data/yard-rules", icon: "ti ti-route", resource: "yard_rules" },
          { label: "Yard Layout", path: "/vehicle-yard/yard-operations/yard-layout", icon: "ti ti-map-2", resource: "yard_layout" },
          { label: "Assign Yard Slot", path: "/vehicle-yard/yard-operations/vehicle-positioning", icon: "ti ti-current-location", resource: "vehicle_positionings" },
          { label: "Move Vehicle", path: "/vehicle-yard/yard-operations/move-vehicle", icon: "ti ti-arrows-move", resource: "vehicle_movements" },
          { label: "Vehicle Positioning", path: "/vehicle-yard/yard-operations/vehicle-positioning", icon: "ti ti-map-pin-2", resource: "vehicle_positionings" },
          { label: "Yard Stock Take", path: "/vehicle-yard/yard-operations/yard-stock-take", icon: "ti ti-checklist", resource: "yard_stock_takes" }
        ]
      },
      {
        label: "Inspection",
        icon: "ti ti-clipboard-search",
        children: [
          { label: "PDI Inspection", path: "/vehicle-yard/inspection/pdi-inspection", icon: "ti ti-clipboard-check", resource: "vehicle_pdis" },
          { label: "Damage Record", path: "/vehicle-yard/inspection/damage-record", icon: "ti ti-alert-triangle", resource: "vehicle_damages" },
          { label: "Hold Vehicle", path: "/vehicle-yard/inspection/hold-vehicle", icon: "ti ti-hand-stop", resource: "vehicle_hold_logs" },
          { label: "Repair Request", path: "/vehicle-yard/inspection/repair-request", icon: "ti ti-tool", resource: "repair_requests" }
        ]
      },
      {
        label: "Outbound",
        icon: "ti ti-truck",
        children: [
          { label: "Outbound Requests", path: "/vehicle-yard/outbound/outbound-requests", icon: "ti ti-send", resource: "outbound_requests" },
          { label: "Outbound Orders", path: "/vehicle-yard/outbound/outbound-orders", icon: "ti ti-file-invoice", resource: "outbound_orders" },
          { label: "Delivery Orders", path: "/vehicle-yard/outbound/delivery-orders", icon: "ti ti-file-export", resource: "delivery_orders" },
          { label: "Actual Outbound", path: "/vehicle-yard/outbound/actual-outbound", icon: "ti ti-truck-delivery", resource: "actual_outbounds" },
          { label: "Gate Out", path: "/vehicle-yard/outbound/gate-out", icon: "ti ti-door-exit", resource: "gate_outs" },
          { label: "BASTK", path: "/vehicle-yard/outbound/bastk", icon: "ti ti-file-certificate", resource: "bastk_batches" }
        ]
      },
      {
        label: "Reports",
        icon: "ti ti-report-analytics",
        children: [
          { label: "Reports Center", path: "/vehicle-yard/reports/center", icon: "ti ti-report", resource: "reports" },
          { label: "Vehicle Inbound Report", path: "/vehicle-yard/reports/vehicle-inbound-report", icon: "ti ti-file-description", resource: "reports" },
          { label: "Yard Occupancy Report", path: "/vehicle-yard/reports/yard-occupancy-report", icon: "ti ti-file-description", resource: "reports" },
          { label: "Vehicle Aging Report", path: "/vehicle-yard/reports/vehicle-aging-report", icon: "ti ti-file-description", resource: "reports" },
          { label: "Outbound History per VIN", path: "/vehicle-yard/reports/outbound-history-per-vin", icon: "ti ti-file-description", resource: "reports" }
        ]
      }
    ]
  },
  {
    label: "Supplier Portal",
    icon: "ti ti-building-factory-2",
    children: [
      { label: "Delivery Tracking", path: "/supplier-portal/delivery-tracking", icon: "ti ti-map-route", resource: "supplier_delivery_updates" },
      { label: "Delivery Photos", path: "/supplier-portal/delivery-photos", icon: "ti ti-photo", resource: "supplier_delivery_photos" },
      { label: "Carrier Confirmations", path: "/supplier-portal/carrier-confirmations", icon: "ti ti-rosette-discount-check", resource: "carrier_confirmations" },
      { label: "Invoice Submission", path: "/supplier-portal/invoice-submission", icon: "ti ti-file-invoice", resource: "carrier_invoice_headers" },
      { label: "Invoice Status", path: "/supplier-portal/invoice-status", icon: "ti ti-checklist", resource: "oem_invoice_status_logs" },
      { label: "FSSC Sync Status", path: "/supplier-portal/fssc-sync-status", icon: "ti ti-refresh-dot", resource: "fssc_status_syncs" }
    ]
  },
  {
    label: "Integration & Admin",
    icon: "ti ti-settings-automation",
    children: [
      {
        label: "Integration Monitor",
        icon: "ti ti-plug-connected",
        children: [
          { label: "Integration Endpoints", path: "/integration-admin/integration-monitor/integration-endpoints", icon: "ti ti-plug", resource: "integration_endpoints" },
          { label: "Integration Jobs", path: "/integration-admin/integration-monitor/integration-jobs", icon: "ti ti-rotate-2", resource: "integration_jobs" },
          { label: "Integration Logs", path: "/integration-admin/integration-monitor/integration-logs", icon: "ti ti-file-search", resource: "integration_logs" }
        ]
      },
      {
        label: "Queue / Retry Center",
        icon: "ti ti-reload",
        children: [
          { label: "Retry Queues", path: "/integration-admin/queue-retry-center/retry-queues", icon: "ti ti-reload", resource: "retry_queues" },
          { label: "Failed Jobs", path: "/integration-admin/queue-retry-center/failed-jobs", icon: "ti ti-alert-octagon", resource: "failed_jobs" }
        ]
      },
      {
        label: "RFID Events",
        icon: "ti ti-wifi",
        children: [
          { label: "RFID Reader Events", path: "/integration-admin/rfid-events/rfid-reader-events", icon: "ti ti-radio", resource: "rfid_reader_events" },
          { label: "RFID Handheld Events", path: "/integration-admin/rfid-events/rfid-handheld-events", icon: "ti ti-device-mobile", resource: "rfid_handheld_events" },
          { label: "RFID Tag Lifecycle", path: "/integration-admin/rfid-events/rfid-tag-lifecycle", icon: "ti ti-tags", resource: "rfid_tag_lifecycle_logs" }
        ]
      },
      {
        label: "API Logs",
        icon: "ti ti-api",
        children: [
          { label: "API Request Logs", path: "/integration-admin/api-logs/api-request-logs", icon: "ti ti-api-app", resource: "api_request_logs" },
          { label: "Middleware Logs", path: "/integration-admin/api-logs/middleware-logs", icon: "ti ti-browser-check", resource: "middleware_logs" }
        ]
      },
      { label: "Users", path: "/settings/users", icon: "ti ti-users", resource: "users" },
      { label: "Roles & Permissions", path: "/settings/roles", icon: "ti ti-shield-lock", resource: "roles" },
      { label: "Approval Matrix", path: "/integration-admin/approval-matrix", icon: "ti ti-checkup-list", resource: "approval_flows" },
      { label: "Numbering Rules", path: "/integration-admin/numbering-rules", icon: "ti ti-hash", resource: "number_sequences" },
      { label: "Audit Trail", path: "/integration-admin/audit-trail", icon: "ti ti-file-search", resource: "audit_logs" },
      {
        label: "Settings",
        icon: "ti ti-settings",
        children: [
          { label: "Navigation Management", path: "/settings/menus", icon: "ti ti-list", resource: "menus" }
        ]
      }
    ]
  }
].freeze

ALLOWED_ROLE_CODES = SYSTEM_ROLES.map { |role| role[:code] }.freeze
KNOWN_SAMPLE_EMAILS = %w[
  technician@example.com
  owner@example.com
  demo@example.com
  test@example.com
].freeze

def menu_resources(nodes)
  nodes.flat_map do |node|
    [ node[:resource], *menu_resources(Array(node[:children])) ]
  end.compact.uniq
end

ALLOWED_ROOT_MENUS = MENU_TREE.map { |node| node[:label] }.freeze
ALLOWED_RESOURCES = menu_resources(MENU_TREE).freeze

def seed_record_model(table_name)
  Class.new(ApplicationRecord) do
    self.table_name = table_name
    self.inheritance_column = :_type_disabled
  end
end

def find_or_assign_uuid(record, attrs)
  record.assign_attributes(attrs)
  record.uuid = SecureRandom.uuid if record.respond_to?(:uuid) && record.uuid.blank?
  record
end

def cleanup_seeded_users!
  User.where(email: KNOWN_SAMPLE_EMAILS).delete_all
end

def cleanup_roles!
  Role.where.not(code: ALLOWED_ROLE_CODES).find_each(&:destroy)
end

def cleanup_menus!
  Menu.roots.find_each(&:destroy)
end

def deduplicate_child_menus!
  # Menus are rebuilt from scratch in the current seed flow.
end

def grant_menu_access!(menu, roles)
  roles.each do |role|
    RoleMenuAccess.find_or_create_by!(role: role, menu: menu).update!(visible: true)
  end
end

def grant_resource_access!(resource, roles)
  return if resource.blank?

  roles.each do |role|
    access = RoleAccess.find_or_create_by!(role: role, resource: resource)
    RoleAccess::ACTIONS.each do |action|
      access.update!("can_#{action}" => true)
    end
  end
end

def seed_menu_tree!(nodes, roles, parent: nil, ancestors: [])
  nodes.each_with_index do |node, index|
    children = Array(node[:children])
    labels = ancestors + [ node[:label] ]
    menu = Menu.new
    menu.parent = parent
    menu.name = node[:label]
    menu.path = node[:path].presence
    menu.icon = node[:icon]
    menu.position = index + 1
    menu.status = 1
    menu.save!

    grant_menu_access!(menu, roles)
    grant_resource_access!(node[:resource], roles)

    seed_menu_tree!(children, roles, parent: menu, ancestors: labels)
  end
end

def cleanup_access_rows!
  RoleAccess.where.not(resource: ALLOWED_RESOURCES).delete_all
  RoleMenuAccess.where.not(role_id: Role.where(code: ALLOWED_ROLE_CODES).select(:id)).delete_all
  RoleMenuAccess.where.not(menu_id: Menu.select(:id)).delete_all
  UserRole.where.not(role_id: Role.where(code: ALLOWED_ROLE_CODES).select(:id)).delete_all
end

def seed_master_data_foundation!(tenant)
  internal_wh = Warehouse.find_or_initialize_by(tenant: tenant, code: "WH-INT-01")
  internal_wh.name = "Chery Internal WH"
  internal_wh.warehouse_type = "internal"
  internal_wh.active = true
  internal_wh.address = "Cikarang"
  internal_wh.save!

  external_wh = Warehouse.find_or_initialize_by(tenant: tenant, code: "WH-EXT-01")
  external_wh.name = "Handal External WH"
  external_wh.warehouse_type = "external"
  external_wh.active = true
  external_wh.address = "Bekasi"
  external_wh.save!

  [
    [ external_wh, "EXT-TR-01", "Ext Transit 01", "transit" ],
    [ internal_wh, "UNPK-A1", "Unpacking A1", "unpacking" ],
    [ internal_wh, "INT-ST-01", "Internal Storage 01", "storage" ]
  ].each do |warehouse, code, name, location_type|
    storage_location = StorageLocation.find_or_initialize_by(warehouse: warehouse, code: code)
    storage_location.tenant = tenant
    storage_location.name = name
    storage_location.location_type = location_type
    storage_location.active = true
    storage_location.rack_no = "R01"
    storage_location.row_no = "A"
    storage_location.level_no = "1"
    storage_location.bin_type = "pallet"
    storage_location.capacity_qty = 100
    storage_location.capacity_volume = 10.5
    storage_location.save!
  end

  main_yard = Yard.find_or_initialize_by(tenant: tenant, code: "YARD-A")
  main_yard.warehouse = internal_wh
  main_yard.name = "Main Vehicle Yard"
  main_yard.yard_type = "vehicle"
  main_yard.active = true
  main_yard.save!

  overflow_yard = Yard.find_or_initialize_by(tenant: tenant, code: "YARD-B")
  overflow_yard.warehouse = external_wh
  overflow_yard.name = "Overflow Yard"
  overflow_yard.yard_type = "vehicle"
  overflow_yard.active = true
  overflow_yard.save!

  north_zone = YardZone.find_or_initialize_by(yard: main_yard, code: "ZONE-A1")
  north_zone.name = "North Zone"
  north_zone.zone_type = "general"
  north_zone.capacity = 40
  north_zone.active = true
  north_zone.save!

  south_zone = YardZone.find_or_initialize_by(yard: main_yard, code: "ZONE-A2")
  south_zone.name = "South Zone"
  south_zone.zone_type = "general"
  south_zone.capacity = 35
  south_zone.active = true
  south_zone.save!

  [ [ "SLOT-A1-01", "A1", "01" ], [ "SLOT-A1-02", "A1", "02" ], [ "SLOT-A2-01", "A2", "01" ] ].each do |code, row_no, column_no|
    zone = code.start_with?("SLOT-A2") ? south_zone : north_zone
    slot = YardSlot.find_by(yard_zone: zone, code: code) ||
           YardSlot.find_by(yard_zone: zone, slot_code: code) ||
           YardSlot.new(yard_zone: zone)
    slot.slot_code = code
    slot.code = code
    slot.row_no = row_no
    slot.column_no = column_no
    slot.capacity_unit = 1
    slot.active = true
    slot.occupancy_status = "empty"
    slot.save!
  end

  yard_rule = YardRule.find_or_initialize_by(tenant: tenant, yard: main_yard, code: "YR-001")
  yard_rule.target_yard_zone = north_zone
  yard_rule.vehicle_model_code = "TIGGO8"
  yard_rule.vehicle_variant_code = "TIGGO8-PREMIUM"
  yard_rule.storage_constraint = "covered_only"
  yard_rule.priority = 1
  yard_rule.active = true
  yard_rule.save!

  vehicle_model = VehicleModel.find_or_initialize_by(tenant: tenant, model_code: "TIGGO8")
  vehicle_model.name = "Tiggo 8"
  vehicle_model.brand_name = "Chery"
  vehicle_model.body_type = "SUV"
  vehicle_model.active = true
  vehicle_model.save!

  vehicle_variant = VehicleVariant.find_or_initialize_by(tenant: tenant, vehicle_model: vehicle_model, variant_code: "TIGGO8-PREMIUM")
  vehicle_variant.variant_name = "Premium"
  vehicle_variant.color_code = "BK"
  vehicle_variant.active = true
  vehicle_variant.save!

  [
    [ "DLR-JKT", "Dealer Jakarta", "021-5551001", "dealer.jakarta@example.com", "Jakarta" ],
    [ "DLR-BDG", "Dealer Bandung", "022-5551002", "dealer.bandung@example.com", "Bandung" ]
  ].each do |code, name, phone, email, address|
    dealer = Dealer.find_or_initialize_by(tenant: tenant, dealer_code: code)
    dealer.dealer_name = name
    dealer.phone = phone
    dealer.email = email
    dealer.address = address
    dealer.active = true
    dealer.save!
  end

  [
    [ "CAR-001", "PT Nusantara Carrier", "car_carrier", "021-770011", "ops@nusantaracarrier.example.com", "Bekasi" ],
    [ "TOW-001", "PT Towing Prima", "towing", "021-770012", "ops@towingprima.example.com", "Cikarang" ]
  ].each do |code, name, type, phone, email, address|
    carrier = Carrier.find_or_initialize_by(tenant: tenant, carrier_code: code)
    carrier.carrier_name = name
    carrier.carrier_type = type
    carrier.phone = phone
    carrier.contact_person = "Operations"
    carrier.email = email
    carrier.address = address
    carrier.tax_no = "NPWP-#{code}"
    carrier.active = true
    carrier.save!
  end

  [ [ "EPC-0001", "available" ], [ "EPC-0002", "available" ], [ "EPC-0003", "bound" ] ].each do |epc_code, status|
    tag = RfidTag.find_or_initialize_by(tenant: tenant, epc_code: epc_code)
    tag.tag_code = epc_code.sub("EPC", "TAG")
    tag.tag_type = "passive"
    tag.status = status
    tag.activated_at = Time.current
    tag.save!
  end
end

def seed_blueprint_master_data!(tenant)
  permission_model = seed_record_model("permissions")
  role_permission_model = seed_record_model("role_permissions")
  part_category_model = seed_record_model("part_categories")
  uom_model = seed_record_model("uoms")
  supplier_model = seed_record_model("suppliers")
  packaging_type_model = seed_record_model("packaging_types")
  part_model = seed_record_model("parts")
  part_supplier_map_model = seed_record_model("part_supplier_maps")
  warehouse_area_model = seed_record_model("warehouse_areas")
  warehouse_zone_model = seed_record_model("warehouse_zones")
  warehouse_location_model = seed_record_model("warehouse_locations")
  inventory_status_model = seed_record_model("inventory_statuses")
  qc_status_model = seed_record_model("qc_statuses")
  production_line_model = seed_record_model("production_lines")
  reason_code_model = seed_record_model("reason_codes")
  vehicle_color_model = seed_record_model("vehicle_colors")

  {
    "BK" => [ "Black", "#000000" ],
    "WH" => [ "White", "#FFFFFF" ],
    "RD" => [ "Red", "#FF0000" ]
  }.each do |code, (name, color_hex)|
    record = vehicle_color_model.find_or_initialize_by(tenant_id: tenant.id, code: code)
    record.name = name
    record.color_hex = color_hex
    record.active = true
    record.save!
  end
  vehicle_status_model = seed_record_model("vehicle_statuses")
  hold_reason_model = seed_record_model("hold_reasons")
  damage_type_model = seed_record_model("damage_types")
  inspection_template_model = seed_record_model("inspection_templates")
  inspection_template_item_model = seed_record_model("inspection_template_items")
  car_carrier_model = seed_record_model("car_carriers")
  towing_company_model = seed_record_model("towing_companies")
  destination_model = seed_record_model("destinations")
  yard_area_model = seed_record_model("yard_areas")

  [
    [ "wms_kd_master", "read", "WMS KD Master Read" ],
    [ "wms_kd_master", "create", "WMS KD Master Create" ],
    [ "wms_kd_master", "update", "WMS KD Master Update" ],
    [ "wms_vehicle_master", "read", "Vehicle Master Read" ],
    [ "wms_vehicle_master", "create", "Vehicle Master Create" ],
    [ "integration_admin", "approve", "Integration Admin Approve" ]
  ].each do |module_code, action_code, name|
    permission = permission_model.find_or_initialize_by(module_code: module_code, action_code: action_code)
    permission.name = name
    permission.active = true
    permission.save!
  end

  permissions = permission_model.all.to_a
  Role.where(code: ALLOWED_ROLE_CODES).find_each do |role|
    permissions.each do |permission|
      role_permission = role_permission_model.find_or_initialize_by(role_id: role.id, permission_id: permission.id)
      role_permission.save!
    end
  end

  {
    "CKD" => [ "KD Parts", "Knocked-down components" ],
    "FASTENER" => [ "Fastener", "Bolt, nut, and clip items" ],
    "CONSUMABLE" => [ "Consumable", "Operational warehouse consumables" ]
  }.each do |code, (name, description)|
    record = part_category_model.find_or_initialize_by(code: code)
    record.name = name
    record.description = description
    record.active = true
    record.save!
  end

  {
    "PCS" => "Pieces",
    "BOX" => "Box",
    "PALLET" => "Pallet",
    "SET" => "Set"
  }.each do |code, name|
    record = uom_model.find_or_initialize_by(code: code)
    record.name = name
    record.active = true
    record.save!
  end

  [
    { code: "SUP-001", name: "PT Alpha Components", supplier_type: "part_supplier", address: "Karawang", contact_person: "Budi", phone: "021-881001", email: "alpha.components@example.com", tax_no: "01.234.567.8-901.000" },
    { code: "SUP-002", name: "PT Beta Logistics", supplier_type: "carrier", address: "Bekasi", contact_person: "Sari", phone: "021-881002", email: "beta.logistics@example.com", tax_no: "01.234.567.8-901.001" },
    { code: "SUP-003", name: "PT Gamma Tow", supplier_type: "towing", address: "Cikarang", contact_person: "Andi", phone: "021-881003", email: "gamma.tow@example.com", tax_no: "01.234.567.8-901.002" }
  ].each do |attrs|
    record = supplier_model.find_or_initialize_by(code: attrs[:code])
    find_or_assign_uuid(record, attrs.except(:code))
    record.code = attrs[:code]
    record.active = true
    record.save!
  end

  [
    { code: "BOX-STD", name: "Standard Box", qty_per_box: 20, qty_per_pallet: 400, description: "Standard corrugated box" },
    { code: "PALLET-120", name: "Pallet 120x100", qty_per_box: 1, qty_per_pallet: 24, description: "Wooden pallet" }
  ].each do |attrs|
    record = packaging_type_model.find_or_initialize_by(code: attrs[:code])
    record.assign_attributes(attrs.except(:code))
    record.active = true
    record.save!
  end

  category_ckd = part_category_model.find_by!(code: "CKD")
  category_fastener = part_category_model.find_by!(code: "FASTENER")
  pcs = uom_model.find_by!(code: "PCS")
  box_pack = packaging_type_model.find_by!(code: "BOX-STD")

  [
    {
      part_no: "KD-ENG-MOUNT-001",
      part_name: "Engine Mount Assembly",
      part_alias: "Engine Mount",
      part_category_id: category_ckd.id,
      uom_id: pcs.id,
      packaging_type_id: box_pack.id,
      barcode: "899100000001",
      qr_code: "QR-KD-ENG-MOUNT-001",
      lot_required: true,
      serial_required: false,
      shelf_life_days: 365,
      min_stock: 50,
      max_stock: 500,
      safety_stock: 120
    },
    {
      part_no: "KD-BOLT-M10-002",
      part_name: "Hex Bolt M10",
      part_alias: "Bolt M10",
      part_category_id: category_fastener.id,
      uom_id: pcs.id,
      packaging_type_id: box_pack.id,
      barcode: "899100000002",
      qr_code: "QR-KD-BOLT-M10-002",
      lot_required: false,
      serial_required: false,
      shelf_life_days: nil,
      min_stock: 500,
      max_stock: 5000,
      safety_stock: 1200
    }
  ].each do |attrs|
    record = part_model.find_or_initialize_by(part_no: attrs[:part_no])
    find_or_assign_uuid(record, attrs.except(:part_no))
    record.part_no = attrs[:part_no]
    record.active = true
    record.save!
  end

  alpha_supplier = supplier_model.find_by!(code: "SUP-001")
  part_model.where(part_no: [ "KD-ENG-MOUNT-001", "KD-BOLT-M10-002" ]).find_each do |part|
    mapping = part_supplier_map_model.find_or_initialize_by(part_id: part.id, supplier_id: alpha_supplier.id)
    mapping.supplier_part_no = "#{alpha_supplier.code}-#{part.part_no}"
    mapping.is_primary = true
    mapping.active = true
    mapping.save!
  end

  Warehouse.order(:id).find_each do |warehouse|
    area_code = "#{warehouse.code}-STG"
    area = warehouse_area_model.find_or_initialize_by(warehouse_id: warehouse.id, code: area_code)
    area.name = "#{warehouse.name} Storage Area"
    area.area_type = warehouse.warehouse_type == "external" ? "transit" : "storage"
    area.active = true
    area.save!

    zone = warehouse_zone_model.find_or_initialize_by(warehouse_id: warehouse.id, code: "#{warehouse.code}-Z1")
    zone.warehouse_area_id = area.id
    zone.name = "#{warehouse.name} Zone 1"
    zone.active = true
    zone.save!

    location = warehouse_location_model.find_or_initialize_by(warehouse_id: warehouse.id, code: "#{warehouse.code}-LOC-01")
    location.warehouse_area_id = area.id
    location.warehouse_zone_id = zone.id
    location.rack_no = "R01"
    location.row_no = "A"
    location.level_no = "1"
    location.bin_type = "pallet"
    location.capacity_qty = 120
    location.capacity_volume = 12.5
    location.active = true
    location.save!
  end

  {
    "AVAILABLE" => [ "Available", true ],
    "RESERVED" => [ "Reserved", false ],
    "BLOCKED" => [ "Blocked", false ],
    "QC" => [ "QC Hold", false ]
  }.each do |code, (name, available_flag)|
    record = inventory_status_model.find_or_initialize_by(code: code)
    record.name = name
    record.available_flag = available_flag
    record.active = true
    record.save!
  end

  {
    "PENDING" => "Pending",
    "PASS" => "Pass",
    "PARTIAL" => "Partial Pass",
    "REJECT" => "Reject"
  }.each do |code, name|
    record = qc_status_model.find_or_initialize_by(code: code)
    record.name = name
    record.active = true
    record.save!
  end

  [
    [ "TRIM-01", "Trim Line 01", "Trim Shop" ],
    [ "FINAL-01", "Final Assembly 01", "Assembly" ]
  ].each do |code, name, area_name|
    record = production_line_model.find_or_initialize_by(code: code)
    record.name = name
    record.area_name = area_name
    record.active = true
    record.save!
  end

  [
    [ "inventory", "ADJ-LOSS", "Stock Loss Adjustment", "adjustment" ],
    [ "vehicle", "HOLD-QC", "QC Hold", "hold" ],
    [ "finance", "INV-DISPUTE", "Invoice Dispute", "adjustment" ]
  ].each do |module_code, code, name, reason_type|
    record = reason_code_model.find_or_initialize_by(module_code: module_code, code: code)
    record.name = name
    record.reason_type = reason_type
    record.active = true
    record.save!
  end

[
    [ "CREATED", "Created", "inbound" ],
    [ "YARD_IN", "Yard In", "inbound" ],
    [ "PARKED", "Parked", "yard" ],
    [ "HOLD", "On Hold", "inspection" ],
    [ "READY", "Ready for Outbound", "outbound" ],
    [ "OUT", "Outbound", "outbound" ]
  ].each do |code, name, category|
    record = vehicle_status_model.find_or_initialize_by(code: code)
    record.name = name
    record.category = category
    record.active = true
    record.save!
  end

  {
    "QC" => "Quality Issue",
    "DMG" => "Damage Pending Repair",
    "DOC" => "Document Incomplete"
  }.each do |code, name|
    record = hold_reason_model.find_or_initialize_by(code: code)
    record.name = name
    record.active = true
    record.save!
  end

  [
    [ "SCRATCH", "Scratch", "minor" ],
    [ "DENT", "Dent", "major" ],
    [ "BROKEN", "Broken Part", "critical" ]
  ].each do |code, name, severity_level|
    record = damage_type_model.find_or_initialize_by(code: code)
    record.name = name
    record.severity_level = severity_level
    record.active = true
    record.save!
  end

  inspection_template = inspection_template_model.find_or_initialize_by(code: "PDI-STD")
  inspection_template.name = "Standard PDI"
  inspection_template.inspection_type = "PDI"
  inspection_template.active = true
  inspection_template.save!

  [
    [ 1, "Body Condition", "checkbox", true ],
    [ 2, "Interior Cleanliness", "checkbox", true ],
    [ 3, "Damage Photo", "photo", false ]
  ].each do |line_no, item_name, item_type, required_flag|
    item = inspection_template_item_model.find_or_initialize_by(inspection_template_id: inspection_template.id, line_no: line_no)
    item.item_name = item_name
    item.item_type = item_type
    item.required_flag = required_flag
    item.active = true
    item.save!
  end

  beta_supplier = supplier_model.find_by!(code: "SUP-002")
  car_carrier = car_carrier_model.find_or_initialize_by(code: "CCR-001")
  car_carrier.supplier_id = beta_supplier.id
  car_carrier.name = "PT Beta Car Carrier"
  car_carrier.contact_person = "Sari"
  car_carrier.phone = "021-881002"
  car_carrier.active = true
  car_carrier.save!

  towing_company = towing_company_model.find_or_initialize_by(code: "TOW-001")
  towing_company.name = "PT Gamma Tow"
  towing_company.active = true
  towing_company.save!

  [
    [ "DST-DLR-JKT", "Dealer Jakarta", "dealer", "Jakarta" ],
    [ "DST-YARD-BKS", "Bekasi Overflow Yard", "yard", "Bekasi" ]
  ].each do |code, name, destination_type, city|
    destination = destination_model.find_or_initialize_by(code: code)
    destination.name = name
    destination.destination_type = destination_type
    destination.city = city
    destination.active = true
    destination.save!
  end

  [
    [ "YA-HDL", "Handal Yard Area", "handal", 400 ],
    [ "YA-CHR", "Chery Yard Area", "chery", 250 ],
    [ "YA-TMP", "Temporary VDC", "temp_vdc", 120 ]
  ].each do |code, name, site_type, capacity_unit|
    area = yard_area_model.find_or_initialize_by(code: code)
    area.name = name
    area.site_type = site_type
    area.capacity_unit = capacity_unit
    area.active = true
    area.save!
  end

  default_yard_area = yard_area_model.find_by!(code: "YA-HDL")
  YardZone.find_each do |zone|
    zone.update!(yard_area_id: default_yard_area.id, capacity_unit: zone.capacity) if zone.respond_to?(:yard_area_id) && zone.yard_area_id.blank?
  end

  YardSlot.find_each do |slot|
    next unless slot.respond_to?(:yard_area_id)

    attrs = { slot_type: "regular", occupied_unit: slot.occupancy_status == "empty" ? 0 : 1 }
    attrs[:yard_area_id] = slot.yard_zone&.yard_area_id if slot.yard_area_id.blank?
    slot.update!(attrs.compact)
  end

  YardRule.find_each do |rule|
    next unless rule.respond_to?(:yard_area_id)

    attrs = {
      yard_area_id: rule.yard&.yard_zones&.first&.yard_area_id || default_yard_area.id,
      rule_name: rule.rule_name.presence || rule.code,
      priority_no: rule.priority_no.presence || rule.priority,
      storage_constraint_json: rule.storage_constraint_json.presence || { legacy_constraint: rule.storage_constraint }.compact,
      model_id: VehicleModel.find_by(model_code: rule.vehicle_model_code)&.id,
      variant_id: VehicleVariant.find_by(variant_code: rule.vehicle_variant_code)&.id
    }
    rule.update!(attrs)
  end
end

def seed_phase_transactions!(actor)
  kd_shipment_model = seed_record_model("kd_shipments")
  packing_list_header_model = seed_record_model("packing_list_headers")
  packing_list_item_model = seed_record_model("packing_list_items")
  receipt_model = seed_record_model("receipts")
  receipt_item_model = seed_record_model("receipt_items")
  qc_inspection_model = seed_record_model("qc_inspections")
  qc_inspection_item_model = seed_record_model("qc_inspection_items")
  putaway_model = seed_record_model("putaways")
  putaway_item_model = seed_record_model("putaway_items")
  inventory_model = seed_record_model("inventories")
  inventory_lot_model = seed_record_model("inventory_lots")
  inventory_movement_model = seed_record_model("inventory_movements")
  transfer_model = seed_record_model("transfers")
  transfer_item_model = seed_record_model("transfer_items")
  stock_adjustment_model = seed_record_model("stock_adjustments")
  stock_adjustment_item_model = seed_record_model("stock_adjustment_items")
  cycle_count_model = seed_record_model("cycle_counts")
  cycle_count_item_model = seed_record_model("cycle_count_items")
  stock_opname_model = seed_record_model("stock_opnames")
  stock_opname_item_model = seed_record_model("stock_opname_items")
  kitting_order_model = seed_record_model("kitting_orders")
  kitting_order_item_model = seed_record_model("kitting_order_items")
  picking_list_model = seed_record_model("picking_lists")
  picking_list_item_model = seed_record_model("picking_list_items")
  issue_header_model = seed_record_model("issue_headers")
  issue_item_model = seed_record_model("issue_items")
  production_return_model = seed_record_model("production_returns")
  production_return_item_model = seed_record_model("production_return_items")
  cripple_product_model = seed_record_model("cripple_products")
  shortage_model = seed_record_model("shortages")
  part_trace_log_model = seed_record_model("part_trace_logs")
  vehicle_model = seed_record_model("vehicles")
  vehicle_import_model = seed_record_model("vehicle_imports")
  vehicle_handover_model = seed_record_model("vehicle_handovers")
  vin_rfid_binding_model = seed_record_model("vin_rfid_bindings")
  vehicle_inbound_model = seed_record_model("vehicle_inbounds")
  vehicle_positioning_model = seed_record_model("vehicle_positionings")
  vehicle_movement_model = seed_record_model("vehicle_movements")
  vehicle_status_log_model = seed_record_model("vehicle_status_logs")
  vehicle_hold_log_model = seed_record_model("vehicle_hold_logs")
  vehicle_pdi_model = seed_record_model("vehicle_pdis")
  vehicle_pdi_item_model = seed_record_model("vehicle_pdi_items")
  vehicle_damage_model = seed_record_model("vehicle_damages")
  repair_request_model = seed_record_model("repair_requests")
  repair_action_model = seed_record_model("repair_actions")
  yard_stock_take_model = seed_record_model("yard_stock_takes")
  yard_stock_take_item_model = seed_record_model("yard_stock_take_items")
  vehicle_maintenance_log_model = seed_record_model("vehicle_maintenance_logs")
  outbound_request_model = seed_record_model("outbound_requests")
  outbound_order_model = seed_record_model("outbound_orders")
  outbound_order_item_model = seed_record_model("outbound_order_items")
  delivery_order_model = seed_record_model("delivery_orders")
  actual_outbound_model = seed_record_model("actual_outbounds")
  gate_out_model = seed_record_model("gate_outs")
  bastk_batch_model = seed_record_model("bastk_batches")
  bastk_item_model = seed_record_model("bastk_items")
  supplier_delivery_update_model = seed_record_model("supplier_delivery_updates")
  supplier_delivery_photo_model = seed_record_model("supplier_delivery_photos")
  carrier_confirmation_model = seed_record_model("carrier_confirmations")
  carrier_invoice_header_model = seed_record_model("carrier_invoice_headers")
  carrier_invoice_item_model = seed_record_model("carrier_invoice_items")
  invoice_approval_log_model = seed_record_model("invoice_approval_logs")
  oem_invoice_status_log_model = seed_record_model("oem_invoice_status_logs")
  fssc_status_sync_model = seed_record_model("fssc_status_syncs")

  supplier = seed_record_model("suppliers").find_by!(code: "SUP-001")
  warehouse = Warehouse.find_by!(code: "WH-INT-01")
  warehouse_area = seed_record_model("warehouse_areas").find_by!(warehouse_id: warehouse.id)
  warehouse_zone = seed_record_model("warehouse_zones").find_by!(warehouse_id: warehouse.id)
  warehouse_location = seed_record_model("warehouse_locations").find_by!(warehouse_id: warehouse.id)
  inventory_status = seed_record_model("inventory_statuses").find_by!(code: "AVAILABLE")
  qc_status = seed_record_model("qc_statuses").find_by!(code: "PASS")
  production_line = seed_record_model("production_lines").find_by!(code: "TRIM-01")
  reason_code = seed_record_model("reason_codes").find_by!(module_code: "inventory", code: "ADJ-LOSS")
  part = seed_record_model("parts").find_by!(part_no: "KD-ENG-MOUNT-001")
  vehicle_color = seed_record_model("vehicle_colors").find_by!(tenant_id: actor.tenant_id, code: "BK")
  vehicle_status = seed_record_model("vehicle_statuses").find_by!(code: "PARKED")
  hold_reason = seed_record_model("hold_reasons").find_by!(code: "QC")
  damage_type = seed_record_model("damage_types").find_by!(code: "SCRATCH")
  inspection_template = seed_record_model("inspection_templates").find_by!(code: "PDI-STD")
  inspection_template_item = seed_record_model("inspection_template_items").find_by!(inspection_template_id: inspection_template.id, line_no: 1)
  yard_area = seed_record_model("yard_areas").find_by!(code: "YA-HDL")
  yard_zone = YardZone.find_by!(code: "ZONE-A1")
  yard_slot = YardSlot.find_by!(code: "SLOT-A1-01")
  dealer = Dealer.find_by!(dealer_code: "DLR-JKT")
  car_carrier = seed_record_model("car_carriers").find_by!(code: "CCR-001")
  destination = seed_record_model("destinations").find_by!(code: "DST-DLR-JKT")
  rfid_tag = RfidTag.find_by!(epc_code: "EPC-0003")

  shipment = kd_shipment_model.find_or_initialize_by(shipment_no: "SHP-2026-0001")
  find_or_assign_uuid(
    shipment,
    shipment_type: "import",
    source_ref_no: "TMS-2026-0001",
    supplier_id: supplier.id,
    vessel_name: "MV Java Logistics",
    shipment_date: Date.current - 5,
    eta_date: Date.current - 2,
    etd_date: Date.current - 7,
    arrival_date: Date.current - 1,
    source_system: "tms",
    status: "imported",
    created_by_id: actor.id
  )
  shipment.save!

  packing_header = packing_list_header_model.find_or_initialize_by(packing_list_no: "PL-2026-0001")
  packing_header.kd_shipment_id = shipment.id
  packing_header.packing_date = Date.current - 3
  packing_header.source_system = "upload"
  packing_header.import_file_name = "packing_list_april.xlsx"
  packing_header.import_status = "imported"
  packing_header.uploaded_by_id = actor.id
  packing_header.save!

  packing_item = packing_list_item_model.find_or_initialize_by(packing_list_header_id: packing_header.id, line_no: 1)
  packing_item.case_mark_no = "CASE-PL-0001"
  packing_item.parent_case_mark_no = nil
  packing_item.packaging_level = "box"
  packing_item.part_id = part.id
  packing_item.part_no = part.part_no
  packing_item.part_name = part.part_name
  packing_item.expected_qty = 24
  packing_item.uom_code = "PCS"
  packing_item.expected_warehouse_id = warehouse.id
  packing_item.expected_location_code = warehouse_location.code
  packing_item.remarks = "Initial import shipment"
  packing_item.save!

  receipt = receipt_model.find_or_initialize_by(receipt_no: "RCV-2026-0001")
  find_or_assign_uuid(
    receipt,
    warehouse_id: warehouse.id,
    receipt_type: "inbound_external",
    source_type: "packing_list",
    source_ref_no: packing_header.packing_list_no,
    supplier_id: supplier.id,
    receipt_date: Time.current - 2.days,
    status: "completed",
    remarks: "Received complete",
    received_by_id: actor.id,
    submitted_at: Time.current - 2.days + 2.hours,
    submitted_by_id: actor.id
  )
  receipt.save!

  receipt_item = receipt_item_model.find_or_initialize_by(receipt_id: receipt.id, line_no: 1)
  receipt_item.packing_list_item_id = packing_item.id
  receipt_item.part_id = part.id
  receipt_item.case_mark_no = packing_item.case_mark_no
  receipt_item.expected_qty = 24
  receipt_item.received_qty = 24
  receipt_item.damaged_qty = 0
  receipt_item.shortage_qty = 0
  receipt_item.qc_status_id = qc_status.id
  receipt_item.inventory_status_id = inventory_status.id
  receipt_item.unpack_required = false
  receipt_item.remarks = "Receipt OK"
  receipt_item.save!

  qc_inspection = qc_inspection_model.find_or_initialize_by(qc_no: "QC-2026-0001")
  find_or_assign_uuid(
    qc_inspection,
    receipt_id: receipt.id,
    inspection_date: Time.current - 2.days + 3.hours,
    result: "pass",
    inspector_id: actor.id,
    remarks: "No issue found",
    status: "completed"
  )
  qc_inspection.save!

  qc_item = qc_inspection_item_model.find_or_initialize_by(qc_inspection_id: qc_inspection.id, receipt_item_id: receipt_item.id)
  qc_item.accepted_qty = 24
  qc_item.rejected_qty = 0
  qc_item.qc_status_id = qc_status.id
  qc_item.notes = "Passed"
  qc_item.save!

  putaway = putaway_model.find_or_initialize_by(putaway_no: "PTW-2026-0001")
  find_or_assign_uuid(
    putaway,
    warehouse_id: warehouse.id,
    putaway_date: Time.current - 2.days + 4.hours,
    status: "completed",
    performed_by_id: actor.id
  )
  putaway.save!

  putaway_item = putaway_item_model.find_or_initialize_by(putaway_id: putaway.id, receipt_item_id: receipt_item.id)
  putaway_item.part_id = part.id
  putaway_item.case_mark_no = receipt_item.case_mark_no
  putaway_item.destination_location_id = warehouse_location.id
  putaway_item.putaway_qty = 24
  putaway_item.remarks = "Stored in main rack"
  putaway_item.save!

  inventory = inventory_model.find_or_initialize_by(
    part_id: part.id,
    warehouse_id: warehouse.id,
    location_id: warehouse_location.id,
    inventory_status_id: inventory_status.id,
    case_mark_no: receipt_item.case_mark_no
  )
  inventory.warehouse_area_id = warehouse_area.id
  inventory.warehouse_zone_id = warehouse_zone.id
  inventory.lot_no = "LOT-2026-0001"
  inventory.serial_no = nil
  inventory.qty_on_hand = 24
  inventory.qty_available = 24
  inventory.qty_reserved = 0
  inventory.qty_blocked = 0
  inventory.qty_damaged = 0
  inventory.received_at = receipt.receipt_date
  inventory.expiry_date = Date.current + 180
  inventory.save!

  inventory_lot = inventory_lot_model.find_or_initialize_by(inventory_id: inventory.id, lot_no: inventory.lot_no)
  inventory_lot.manufacture_date = Date.current - 30
  inventory_lot.expiry_date = inventory.expiry_date
  inventory_lot.qty = 24
  inventory_lot.save!

  movement = inventory_movement_model.find_or_initialize_by(movement_no: "MOV-2026-0001")
  find_or_assign_uuid(
    movement,
    movement_type: "putaway",
    reference_type: "Putaway",
    reference_id: putaway.id,
    part_id: part.id,
    inventory_id: inventory.id,
    source_warehouse_id: warehouse.id,
    destination_warehouse_id: warehouse.id,
    destination_location_id: warehouse_location.id,
    case_mark_no: inventory.case_mark_no,
    lot_no: inventory.lot_no,
    qty: 24,
    balance_after: 24,
    movement_at: putaway.putaway_date,
    performed_by_id: actor.id,
    remarks: "Initial putaway"
  )
  movement.save!

  transfer = transfer_model.find_or_initialize_by(transfer_no: "TRF-2026-0001")
  transfer.transfer_type = "location"
  transfer.source_warehouse_id = warehouse.id
  transfer.destination_warehouse_id = warehouse.id
  transfer.transfer_date = Time.current - 1.day
  transfer.reason_code_id = reason_code.id
  transfer.status = "completed"
  transfer.created_by_id = actor.id
  transfer.save!

  transfer_item = transfer_item_model.find_or_initialize_by(transfer_id: transfer.id, part_id: part.id, source_location_id: warehouse_location.id, destination_location_id: warehouse_location.id)
  transfer_item.case_mark_no = inventory.case_mark_no
  transfer_item.lot_no = inventory.lot_no
  transfer_item.qty = 2
  transfer_item.remarks = "Internal rearrangement"
  transfer_item.save!

  stock_adjustment = stock_adjustment_model.find_or_initialize_by(adjustment_no: "ADJ-2026-0001")
  stock_adjustment.warehouse_id = warehouse.id
  stock_adjustment.adjustment_date = Time.current - 1.day
  stock_adjustment.reason_code_id = reason_code.id
  stock_adjustment.status = "approved"
  stock_adjustment.requested_by_id = actor.id
  stock_adjustment.approved_by_id = actor.id
  stock_adjustment.approved_at = Time.current - 1.day + 1.hour
  stock_adjustment.remarks = "Minor variance"
  stock_adjustment.save!

  adjustment_item = stock_adjustment_item_model.find_or_initialize_by(stock_adjustment_id: stock_adjustment.id, inventory_id: inventory.id)
  adjustment_item.system_qty = 24
  adjustment_item.actual_qty = 23
  adjustment_item.variance_qty = -1
  adjustment_item.notes = "One unit missing during check"
  adjustment_item.save!

  cycle_count = cycle_count_model.find_or_initialize_by(count_no: "CC-2026-0001")
  cycle_count.warehouse_id = warehouse.id
  cycle_count.scope_type = "location"
  cycle_count.scope_ref_id = warehouse_location.id
  cycle_count.schedule_date = Date.current
  cycle_count.count_date = Date.current
  cycle_count.status = "approved"
  cycle_count.created_by_id = actor.id
  cycle_count.save!

  cycle_count_item = cycle_count_item_model.find_or_initialize_by(cycle_count_id: cycle_count.id, inventory_id: inventory.id)
  cycle_count_item.system_qty = 23
  cycle_count_item.count_qty = 23
  cycle_count_item.variance_qty = 0
  cycle_count_item.status = "match"
  cycle_count_item.counted_by_id = actor.id
  cycle_count_item.save!

  stock_opname = stock_opname_model.find_or_initialize_by(opname_no: "SOP-2026-0001")
  stock_opname.warehouse_id = warehouse.id
  stock_opname.start_date = Date.current - 1
  stock_opname.end_date = Date.current
  stock_opname.freeze_scope = "location"
  stock_opname.status = "approved"
  stock_opname.variance_total = 0
  stock_opname.created_by_id = actor.id
  stock_opname.approved_by_id = actor.id
  stock_opname.save!

  stock_opname_item = stock_opname_item_model.find_or_initialize_by(stock_opname_id: stock_opname.id, inventory_id: inventory.id)
  stock_opname_item.system_qty = 23
  stock_opname_item.count_qty_1 = 23
  stock_opname_item.count_qty_2 = 23
  stock_opname_item.final_qty = 23
  stock_opname_item.variance_qty = 0
  stock_opname_item.status = "approved"
  stock_opname_item.save!

  kitting_order = kitting_order_model.find_or_initialize_by(kitting_no: "KIT-2026-0001")
  kitting_order.request_no = "REQ-TRIM-001"
  kitting_order.production_line_id = production_line.id
  kitting_order.schedule_date = Date.current + 1
  kitting_order.kitting_type = "by_shift"
  kitting_order.status = "released"
  kitting_order.requested_by_id = actor.id
  kitting_order.approved_by_id = actor.id
  kitting_order.save!

  kitting_item = kitting_order_item_model.find_or_initialize_by(kitting_order_id: kitting_order.id, part_id: part.id)
  kitting_item.required_qty = 10
  kitting_item.picked_qty = 10
  kitting_item.shortage_qty = 0
  kitting_item.status = "complete"
  kitting_item.save!

  picking_list = picking_list_model.find_or_initialize_by(picking_no: "PICK-2026-0001")
  picking_list.kitting_order_id = kitting_order.id
  picking_list.warehouse_id = warehouse.id
  picking_list.picking_date = Time.current
  picking_list.status = "completed"
  picking_list.created_by_id = actor.id
  picking_list.save!

  picking_item = picking_list_item_model.find_or_initialize_by(picking_list_id: picking_list.id, part_id: part.id, source_location_id: warehouse_location.id)
  picking_item.case_mark_no = inventory.case_mark_no
  picking_item.lot_no = inventory.lot_no
  picking_item.required_qty = 10
  picking_item.picked_qty = 10
  picking_item.save!

  issue_header = issue_header_model.find_or_initialize_by(issue_no: "ISS-2026-0001")
  issue_header.issue_date = Time.current
  issue_header.production_line_id = production_line.id
  issue_header.issue_type = "kitting"
  issue_header.reference_no = kitting_order.kitting_no
  issue_header.status = "posted"
  issue_header.issued_by_id = actor.id
  issue_header.save!

  issue_item = issue_item_model.find_or_initialize_by(issue_header_id: issue_header.id, part_id: part.id, source_location_id: warehouse_location.id)
  issue_item.case_mark_no = inventory.case_mark_no
  issue_item.lot_no = inventory.lot_no
  issue_item.qty = 10
  issue_item.destination_line_id = production_line.id
  issue_item.remarks = "Issued to line"
  issue_item.save!

  production_return = production_return_model.find_or_initialize_by(return_no: "RET-2026-0001")
  production_return.return_date = Time.current
  production_return.production_line_id = production_line.id
  production_return.status = "posted"
  production_return.returned_by_id = actor.id
  production_return.save!

  production_return_item = production_return_item_model.find_or_initialize_by(production_return_id: production_return.id, part_id: part.id)
  production_return_item.case_mark_no = "RET-CASE-001"
  production_return_item.lot_no = inventory.lot_no
  production_return_item.qty = 1
  production_return_item.return_condition = "good"
  production_return_item.destination_location_id = warehouse_location.id
  production_return_item.save!

  cripple_product = cripple_product_model.find_or_initialize_by(record_no: "NG-2026-0001")
  cripple_product.receipt_item_id = receipt_item.id
  cripple_product.production_return_item_id = production_return_item.id
  cripple_product.part_id = part.id
  cripple_product.case_mark_no = receipt_item.case_mark_no
  cripple_product.qty = 1
  cripple_product.reason_code_id = reason_code.id
  cripple_product.remarks = "Damaged during handling"
  cripple_product.recorded_at = Time.current
  cripple_product.recorded_by_id = actor.id
  cripple_product.save!

  shortage = shortage_model.find_or_initialize_by(shortage_no: "SRT-2026-0001")
  shortage.source_type = "issue"
  shortage.source_id = issue_header.id
  shortage.part_id = part.id
  shortage.expected_qty = 10
  shortage.actual_qty = 10
  shortage.shortage_qty = 0
  shortage.status = "closed"
  shortage.save!

  trace = part_trace_log_model.find_or_initialize_by(trace_no: "TRACE-2026-0001")
  trace.part_id = part.id
  trace.case_mark_no = inventory.case_mark_no
  trace.lot_no = inventory.lot_no
  trace.source_module = "issue"
  trace.source_ref_id = issue_header.id
  trace.event_at = Time.current
  trace.remarks = "Issued to production"
  trace.save!

  vehicle_import = vehicle_import_model.find_or_initialize_by(batch_no: "VIN-IMP-2026-0001")
  vehicle_import.source_system = "hyvision"
  vehicle_import.import_date = Time.current - 2.days
  vehicle_import.total_rows = 1
  vehicle_import.success_rows = 1
  vehicle_import.failed_rows = 0
  vehicle_import.status = "completed"
  vehicle_import.imported_by_id = actor.id
  vehicle_import.save!

  vehicle_record = vehicle_model.find_or_initialize_by(vin: "LVVDB21B0AA000001")
  find_or_assign_uuid(
    vehicle_record,
    engine_no: "ENG-2026-0001",
    vehicle_model_id: VehicleModel.find_by!(model_code: "TIGGO8").id,
    vehicle_variant_id: VehicleVariant.find_by!(variant_code: "TIGGO8-PREMIUM").id,
    vehicle_color_id: vehicle_color.id,
    production_date: Date.current - 10,
    source_line_id: production_line.id,
    current_status_id: vehicle_status.id,
    current_yard_slot_id: yard_slot.id,
    hold_flag: false,
    washing_status: "done",
    pdi_status: "pass",
    outbound_status: "planned",
    active: true
  )
  vehicle_record.save!

  handover = vehicle_handover_model.find_or_initialize_by(handover_no: "HOV-2026-0001")
  handover.vehicle_id = vehicle_record.id
  handover.handover_date = Time.current - 2.days + 1.hour
  handover.source_line_id = production_line.id
  handover.target_yard_area_id = yard_area.id
  handover.received_by_id = actor.id
  handover.status = "completed"
  handover.remarks = "Vehicle received from line"
  handover.save!

  binding = vin_rfid_binding_model.find_or_initialize_by(vehicle_id: vehicle_record.id, rfid_tag_id: rfid_tag.id)
  binding.bind_date = Time.current - 2.days + 2.hours
  binding.bind_by_id = actor.id
  binding.active_flag = true
  binding.save!

  vehicle_inbound = vehicle_inbound_model.find_or_initialize_by(inbound_no: "VIN-IN-2026-0001")
  vehicle_inbound.vehicle_id = vehicle_record.id
  vehicle_inbound.inbound_date = Time.current - 2.days + 2.hours
  vehicle_inbound.inbound_source = "production"
  vehicle_inbound.target_yard_area_id = yard_area.id
  vehicle_inbound.status = "completed"
  vehicle_inbound.verified_by_id = actor.id
  vehicle_inbound.save!

  positioning = vehicle_positioning_model.find_or_initialize_by(positioning_no: "POS-2026-0001")
  positioning.vehicle_id = vehicle_record.id
  positioning.yard_slot_id = yard_slot.id
  positioning.positioned_at = Time.current - 2.days + 3.hours
  positioning.positioned_by_id = actor.id
  positioning.remarks = "Initial parking"
  positioning.save!

  vehicle_move = vehicle_movement_model.find_or_initialize_by(movement_no: "VMV-2026-0001")
  vehicle_move.vehicle_id = vehicle_record.id
  vehicle_move.source_slot_id = yard_slot.id
  vehicle_move.destination_slot_id = yard_slot.id
  vehicle_move.movement_reason = "relocation"
  vehicle_move.moved_at = Time.current - 1.day
  vehicle_move.moved_by_id = actor.id
  vehicle_move.remarks = "Adjusted parking sequence"
  vehicle_move.save!

  status_log = vehicle_status_log_model.find_or_initialize_by(vehicle_id: vehicle_record.id, changed_at: Time.current - 2.days + 3.hours)
  status_log.old_status_id = seed_record_model("vehicle_statuses").find_by!(code: "YARD_IN").id
  status_log.new_status_id = vehicle_status.id
  status_log.changed_by_id = actor.id
  status_log.source_type = "manual"
  status_log.source_ref_id = positioning.id
  status_log.remarks = "Vehicle parked"
  status_log.save!

  hold_log = vehicle_hold_log_model.find_or_initialize_by(vehicle_id: vehicle_record.id, hold_status: "released")
  hold_log.hold_reason_id = hold_reason.id
  hold_log.hold_at = Time.current - 18.hours
  hold_log.hold_by_id = actor.id
  hold_log.released_at = Time.current - 16.hours
  hold_log.released_by_id = actor.id
  hold_log.remarks = "Short QC hold"
  hold_log.save!

  vehicle_pdi = vehicle_pdi_model.find_or_initialize_by(pdi_no: "PDI-2026-0001")
  vehicle_pdi.vehicle_id = vehicle_record.id
  vehicle_pdi.inspection_template_id = inspection_template.id
  vehicle_pdi.result = "pass"
  vehicle_pdi.washing_status = "done"
  vehicle_pdi.checked_at = Time.current - 12.hours
  vehicle_pdi.checked_by_id = actor.id
  vehicle_pdi.remarks = "Ready for outbound"
  vehicle_pdi.save!

  vehicle_pdi_item = vehicle_pdi_item_model.find_or_initialize_by(vehicle_pdi_id: vehicle_pdi.id, inspection_template_item_id: inspection_template_item.id)
  vehicle_pdi_item.result_value = "ok"
  vehicle_pdi_item.notes = "Checked"
  vehicle_pdi_item.save!

  vehicle_damage = vehicle_damage_model.find_or_initialize_by(damage_no: "DMG-2026-0001")
  vehicle_damage.vehicle_id = vehicle_record.id
  vehicle_damage.damage_type_id = damage_type.id
  vehicle_damage.location_on_vehicle = "Rear bumper"
  vehicle_damage.severity = "minor"
  vehicle_damage.photo_count = 1
  vehicle_damage.status = "resolved"
  vehicle_damage.reported_at = Time.current - 20.hours
  vehicle_damage.reported_by_id = actor.id
  vehicle_damage.remarks = "Minor scratch resolved"
  vehicle_damage.save!

  repair_request = repair_request_model.find_or_initialize_by(repair_no: "REP-2026-0001")
  repair_request.vehicle_damage_id = vehicle_damage.id
  repair_request.vehicle_id = vehicle_record.id
  repair_request.request_date = Time.current - 19.hours
  repair_request.repair_status = "completed"
  repair_request.requested_by_id = actor.id
  repair_request.completed_at = Time.current - 17.hours
  repair_request.save!

  repair_action = repair_action_model.find_or_initialize_by(repair_request_id: repair_request.id, action_date: Time.current - 18.hours)
  repair_action.action_notes = "Scratch polished"
  repair_action.performed_by_id = actor.id
  repair_action.status = "done"
  repair_action.save!

  yard_stock_take = yard_stock_take_model.find_or_initialize_by(stock_take_no: "YST-2026-0001")
  yard_stock_take.yard_area_id = yard_area.id
  yard_stock_take.stock_take_date = Date.current
  yard_stock_take.method = "manual"
  yard_stock_take.status = "reconciled"
  yard_stock_take.created_by_id = actor.id
  yard_stock_take.save!

  yard_stock_take_item = yard_stock_take_item_model.find_or_initialize_by(yard_stock_take_id: yard_stock_take.id, vehicle_id: vehicle_record.id)
  yard_stock_take_item.expected_slot_id = yard_slot.id
  yard_stock_take_item.found_slot_id = yard_slot.id
  yard_stock_take_item.found_flag = true
  yard_stock_take_item.variance_flag = false
  yard_stock_take_item.notes = "Found in expected slot"
  yard_stock_take_item.save!

  maintenance_log = vehicle_maintenance_log_model.find_or_initialize_by(vehicle_id: vehicle_record.id, maintenance_type: "washing")
  maintenance_log.scheduled_date = Date.current - 1
  maintenance_log.performed_date = Date.current - 1
  maintenance_log.status = "completed"
  maintenance_log.notes = "Vehicle washed before PDI"
  maintenance_log.performed_by_id = actor.id
  maintenance_log.save!

  outbound_request = outbound_request_model.find_or_initialize_by(request_no: "OBR-2026-0001")
  outbound_request.source_system = "DMS"
  outbound_request.outbound_type = "sales_order"
  outbound_request.sales_order_no = "SO-2026-0001"
  outbound_request.request_date = Time.current - 8.hours
  outbound_request.dealer_id = dealer.id
  outbound_request.status = "processed"
  outbound_request.raw_payload_json = { source: "seed" }
  outbound_request.save!

  outbound_order = outbound_order_model.find_or_initialize_by(outbound_no: "OUT-2026-0001")
  outbound_order.outbound_type = "sales_order"
  outbound_order.request_source = "DMS"
  outbound_order.outbound_request_id = outbound_request.id
  outbound_order.dealer_id = dealer.id
  outbound_order.carrier_id = car_carrier.id
  outbound_order.destination_id = destination.id
  outbound_order.outbound_date = Date.current
  outbound_order.status = "completed"
  outbound_order.sales_order_no = outbound_request.sales_order_no
  outbound_order.delivery_order_no = "DO-2026-0001"
  outbound_order.created_by_id = actor.id
  outbound_order.save!

  outbound_item = outbound_order_item_model.find_or_initialize_by(outbound_order_id: outbound_order.id, vehicle_id: vehicle_record.id)
  outbound_item.vin = vehicle_record.vin
  outbound_item.sequence_no = 1
  outbound_item.pick_status = "picked"
  outbound_item.load_status = "loaded"
  outbound_item.outbound_status = "outbound"
  outbound_item.save!

  delivery_order = delivery_order_model.find_or_initialize_by(delivery_order_no: "DO-2026-0001")
  delivery_order.outbound_order_id = outbound_order.id
  delivery_order.issue_date = Date.current
  delivery_order.printed_at = Time.current - 6.hours
  delivery_order.printed_by_id = actor.id
  delivery_order.status = "released"
  delivery_order.save!

  actual_outbound = actual_outbound_model.find_or_initialize_by(actual_outbound_no: "AOB-2026-0001")
  actual_outbound.outbound_order_id = outbound_order.id
  actual_outbound.actual_outbound_date = Time.current - 5.hours
  actual_outbound.carrier_id = car_carrier.id
  actual_outbound.gate_no = "G1"
  actual_outbound.confirmed_by_id = actor.id
  actual_outbound.remarks = "Loaded and departed"
  actual_outbound.save!

  gate_out = gate_out_model.find_or_initialize_by(gate_out_no: "GTO-2026-0001")
  gate_out.vehicle_id = vehicle_record.id
  gate_out.outbound_order_id = outbound_order.id
  gate_out.actual_outbound_id = actual_outbound.id
  gate_out.gate_out_time = Time.current - 4.hours
  gate_out.gate_no = "G1"
  gate_out.verified_by_id = actor.id
  gate_out.save!

  bastk_batch = bastk_batch_model.find_or_initialize_by(bastk_batch_no: "BST-2026-0001")
  bastk_batch.outbound_order_id = outbound_order.id
  bastk_batch.print_count = 1
  bastk_batch.printed_at = Time.current - 4.hours
  bastk_batch.printed_by_id = actor.id
  bastk_batch.save!

  bastk_item = bastk_item_model.find_or_initialize_by(bastk_batch_id: bastk_batch.id, vehicle_id: vehicle_record.id)
  bastk_item.vin = vehicle_record.vin
  bastk_item.signed_flag = true
  bastk_item.save!

  delivery_update = supplier_delivery_update_model.find_or_initialize_by(delivery_update_no: "DLV-2026-0001")
  delivery_update.carrier_id = car_carrier.id
  delivery_update.delivery_order_id = delivery_order.id
  delivery_update.outbound_order_id = outbound_order.id
  delivery_update.pickup_date = Date.current
  delivery_update.receiving_date = Date.current
  delivery_update.status = "completed"
  delivery_update.final_submitted_flag = true
  delivery_update.updated_by_id = actor.id
  delivery_update.save!

  delivery_photo = supplier_delivery_photo_model.find_or_initialize_by(supplier_delivery_update_id: delivery_update.id, photo_type: "unit")
  delivery_photo.attachment_id = 0
  delivery_photo.save!

  carrier_confirmation = carrier_confirmation_model.find_or_initialize_by(outbound_order_id: outbound_order.id, carrier_id: car_carrier.id)
  carrier_confirmation.confirm_status = "confirmed"
  carrier_confirmation.confirmed_at = Time.current - 7.hours
  carrier_confirmation.note = "Carrier accepted shipment"
  carrier_confirmation.save!

  carrier_invoice = carrier_invoice_header_model.find_or_initialize_by(invoice_no: "INV-2026-0001")
  carrier_invoice.carrier_id = car_carrier.id
  carrier_invoice.invoice_date = Date.current
  carrier_invoice.tax_base_amount = 1_000_000
  carrier_invoice.vat_amount = 110_000
  carrier_invoice.withholding_amount = 20_000
  carrier_invoice.total_amount = 1_090_000
  carrier_invoice.payment_status = "processed"
  carrier_invoice.fssc_no = "FSSC-2026-0001"
  carrier_invoice.status = "approved"
  carrier_invoice.submitted_by_id = actor.id
  carrier_invoice.save!

  carrier_invoice_item = carrier_invoice_item_model.find_or_initialize_by(carrier_invoice_header_id: carrier_invoice.id, vehicle_id: vehicle_record.id)
  carrier_invoice_item.outbound_order_id = outbound_order.id
  carrier_invoice_item.vin = vehicle_record.vin
  carrier_invoice_item.dealer_id = dealer.id
  carrier_invoice_item.shipping_fee = 1_000_000
  carrier_invoice_item.remarks = "Single unit shipment"
  carrier_invoice_item.save!

  invoice_log = invoice_approval_log_model.find_or_initialize_by(carrier_invoice_header_id: carrier_invoice.id, changed_at: Time.current - 2.hours)
  invoice_log.old_status = "submitted"
  invoice_log.new_status = "approved"
  invoice_log.changed_by_id = actor.id
  invoice_log.notes = "Approved for payment"
  invoice_log.save!

  oem_status = oem_invoice_status_log_model.find_or_initialize_by(carrier_invoice_header_id: carrier_invoice.id, changed_at: Time.current - 1.hour)
  oem_status.status = "processed"
  oem_status.fssc_no = carrier_invoice.fssc_no
  oem_status.changed_by_id = actor.id
  oem_status.save!

  fssc_sync = fssc_status_sync_model.find_or_initialize_by(carrier_invoice_header_id: carrier_invoice.id)
  fssc_sync.request_payload = { invoice_no: carrier_invoice.invoice_no }
  fssc_sync.response_payload = { status: "success" }
  fssc_sync.sync_status = "success"
  fssc_sync.synced_at = Time.current - 30.minutes
  fssc_sync.save!
end

def seed_governance_and_integration!(actor)
  approval_flow_model = seed_record_model("approval_flows")
  approval_step_model = seed_record_model("approval_steps")
  approval_log_model = seed_record_model("approval_logs")
  audit_log_model = seed_record_model("audit_logs")
  attachment_model = seed_record_model("attachments")
  notification_model = seed_record_model("notifications")
  number_sequence_model = seed_record_model("number_sequences")
  integration_endpoint_model = seed_record_model("integration_endpoints")
  integration_job_model = seed_record_model("integration_jobs")
  integration_log_model = seed_record_model("integration_logs")
  api_request_log_model = seed_record_model("api_request_logs")
  retry_queue_model = seed_record_model("retry_queues")
  hyvision_import_job_model = seed_record_model("hyvision_import_jobs")
  dms_order_model = seed_record_model("dms_orders")
  sap_sync_job_model = seed_record_model("sap_sync_jobs")
  tms_shipment_model = seed_record_model("tms_shipments")
  fssc_status_job_model = seed_record_model("fssc_status_jobs")
  rfid_reader_event_model = seed_record_model("rfid_reader_events")
  rfid_handheld_event_model = seed_record_model("rfid_handheld_events")
  rfid_tag_lifecycle_log_model = seed_record_model("rfid_tag_lifecycle_logs")

  [
    [ "inventory", "stock_adjustment", "Inventory Adjustment Approval" ],
    [ "finance", "carrier_invoice", "Carrier Invoice Approval" ]
  ].each do |module_code, document_type, name|
    flow = approval_flow_model.find_or_initialize_by(module_code: module_code, document_type: document_type)
    flow.name = name
    flow.active = true
    flow.save!
  end

  {
    [ "inventory", "stock_adjustment" ] => [ %w[administrator approve], %w[super_admin approve] ],
    [ "finance", "carrier_invoice" ] => [ %w[administrator verify], %w[super_admin approve] ]
  }.each do |(module_code, document_type), steps|
    flow = approval_flow_model.find_by!(module_code: module_code, document_type: document_type)
    steps.each_with_index do |(role_code, action_type), index|
      step = approval_step_model.find_or_initialize_by(approval_flow_id: flow.id, step_no: index + 1)
      step.role_code = role_code
      step.action_type = action_type
      step.required_flag = true
      step.active = true
      step.save!
    end
  end

  carrier_invoice = seed_record_model("carrier_invoice_headers").find_by!(invoice_no: "INV-2026-0001")
  approval_flow = approval_flow_model.find_by!(module_code: "finance", document_type: "carrier_invoice")
  approval_log = approval_log_model.find_or_initialize_by(document_type: "carrier_invoice_headers", document_id: carrier_invoice.id, step_no: 2)
  approval_log.approval_flow_id = approval_flow.id
  approval_log.action = "approve"
  approval_log.acted_by_id = actor.id
  approval_log.acted_at = Time.current - 2.hours
  approval_log.remarks = "Approved via seed baseline"
  approval_log.save!

  receipt = seed_record_model("receipts").find_by!(receipt_no: "RCV-2026-0001")
  audit_log = audit_log_model.find_or_initialize_by(auditable_type: "Receipt", auditable_id: receipt.id, action: "create")
  audit_log.user_id = actor.id
  audit_log.old_values_json = {}
  audit_log.new_values_json = { receipt_no: receipt.receipt_no, status: receipt.status }
  audit_log.ip_address = "127.0.0.1"
  audit_log.user_agent = "seed-script"
  audit_log.created_at = Time.current - 2.days
  audit_log.save!

  attachment = attachment_model.find_or_initialize_by(file_path: "/uploads/seeds/invoice/inv-2026-0001.pdf")
  attachment.uuid ||= SecureRandom.uuid
  attachment.attachable_type = "CarrierInvoiceHeader"
  attachment.attachable_id = carrier_invoice.id
  attachment.category = "photo_invoice"
  attachment.file_name = "inv-2026-0001.pdf"
  attachment.file_size = 125_000
  attachment.content_type = "application/pdf"
  attachment.uploaded_by_id = actor.id
  attachment.uploaded_at = Time.current - 90.minutes
  attachment.save!

  [
    [ "receipt", "RCV", nil, "yearly" ],
    [ "putaway", "PTW", nil, "yearly" ],
    [ "outbound", "OUT", nil, "yearly" ],
    [ "invoice", "INV", nil, "yearly" ]
  ].each do |module_code, prefix, plant_code, period_type|
    sequence = number_sequence_model.find_or_initialize_by(module_code: module_code, prefix: prefix, plant_code: plant_code)
    sequence.period_type = period_type
    sequence.current_value = 1
    sequence.reset_rule = "yearly"
    sequence.active = true
    sequence.save!
  end

  notification = notification_model.find_or_initialize_by(user_id: actor.id, title: "Outbound Completed")
  notification.message = "Outbound OUT-2026-0001 has completed successfully."
  notification.notification_type = "success"
  notification.reference_type = "OutboundOrder"
  notification.reference_id = seed_record_model("outbound_orders").find_by!(outbound_no: "OUT-2026-0001").id
  notification.active = true
  notification.save!

  [
    [ "DMS-OUTBOUND", "DMS Outbound Push", "dms", "https://dms.example.com/outbound", "POST" ],
    [ "HYVISION-VIN", "Hyvision VIN Import", "hyvision", "https://hyvision.example.com/vins", "GET" ],
    [ "FSSC-INVOICE", "FSSC Invoice Sync", "fssc", "https://fssc.example.com/invoices", "POST" ],
    [ "RFID-MW", "RFID Middleware", "rfid", "https://rfid.example.com/events", "POST" ]
  ].each do |code, name, endpoint_type, url, method|
    endpoint = integration_endpoint_model.find_or_initialize_by(code: code)
    endpoint.name = name
    endpoint.endpoint_type = endpoint_type
    endpoint.url = url
    endpoint.method = method
    endpoint.active = true
    endpoint.save!
  end

  dms_endpoint = integration_endpoint_model.find_by!(code: "DMS-OUTBOUND")
  integration_job = integration_job_model.find_or_initialize_by(integration_endpoint_id: dms_endpoint.id, payload_ref: "OUT-2026-0001")
  integration_job.integration_type = "outbound_push"
  integration_job.source_module = "vehicle"
  integration_job.request_payload = { outbound_no: "OUT-2026-0001" }
  integration_job.response_payload = { status: "success" }
  integration_job.status = "success"
  integration_job.retry_count = 0
  integration_job.next_retry_at = nil
  integration_job.save!

  %w[request response].each do |log_type|
    log = integration_log_model.find_or_initialize_by(integration_job_id: integration_job.id, log_type: log_type)
    log.log_message = log_type == "request" ? "Outbound payload sent" : "Outbound acknowledged by DMS"
    log.logged_at = Time.current - 40.minutes
    log.save!
  end

  api_log = api_request_log_model.find_or_initialize_by(source_system: "dms", endpoint: "/outbound", requested_at: Time.current.change(sec: 0))
  api_log.request_method = "POST"
  api_log.request_payload = { outbound_no: "OUT-2026-0001" }
  api_log.response_code = 200
  api_log.response_body = { result: "ok" }
  api_log.save!

  retry_queue = retry_queue_model.find_or_initialize_by(source_module: "integration", source_ref_id: integration_job.id, retry_type: "integration")
  retry_queue.status = "done"
  retry_queue.retry_count = 0
  retry_queue.next_retry_at = nil
  retry_queue.save!

  hyvision_job = hyvision_import_job_model.find_or_initialize_by(batch_no: "HYV-2026-0001")
  hyvision_job.status = "processed"
  hyvision_job.requested_at = Time.current - 2.days
  hyvision_job.processed_at = Time.current - 2.days + 5.minutes
  hyvision_job.total_rows = 1
  hyvision_job.success_rows = 1
  hyvision_job.failed_rows = 0
  hyvision_job.save!

  dms_order = dms_order_model.find_or_initialize_by(external_order_no: "DMS-ORD-2026-0001")
  dms_order.sales_order_no = "SO-2026-0001"
  dms_order.payload_json = { dealer: "DLR-JKT", vin_count: 1 }
  dms_order.status = "received"
  dms_order.received_at = Time.current - 8.hours
  dms_order.save!

  sap_sync = sap_sync_job_model.find_or_initialize_by(reference_type: "CarrierInvoiceHeader", reference_id: carrier_invoice.id)
  sap_sync.status = "success"
  sap_sync.request_payload = { invoice_no: carrier_invoice.invoice_no }
  sap_sync.response_payload = { sap_doc_no: "SAP-2026-0001" }
  sap_sync.synced_at = Time.current - 20.minutes
  sap_sync.save!

  shipment = seed_record_model("kd_shipments").find_by!(shipment_no: "SHP-2026-0001")
  tms_shipment = tms_shipment_model.find_or_initialize_by(shipment_no: shipment.shipment_no)
  tms_shipment.carrier_name = "PT Beta Car Carrier"
  tms_shipment.payload_json = { vessel_name: shipment.vessel_name }
  tms_shipment.status = "received"
  tms_shipment.received_at = Time.current - 3.days
  tms_shipment.save!

  fssc_job = fssc_status_job_model.find_or_initialize_by(carrier_invoice_header_id: carrier_invoice.id)
  fssc_job.status = "success"
  fssc_job.request_payload = { invoice_no: carrier_invoice.invoice_no }
  fssc_job.response_payload = { fssc_no: carrier_invoice.fssc_no, status: "processed" }
  fssc_job.processed_at = Time.current - 15.minutes
  fssc_job.save!

  rfid_tag = RfidTag.find_by!(epc_code: "EPC-0003")
  yard_zone = YardZone.find_by!(code: "ZONE-A1")
  reader_event = rfid_reader_event_model.find_or_initialize_by(reader_code: "RD-01", epc_code: rfid_tag.epc_code, read_at: Time.current - 3.hours)
  reader_event.area_code = "YA-HDL"
  reader_event.zone_code = yard_zone.code
  reader_event.raw_payload = { strength: -45, antenna: 2 }
  reader_event.save!

  handheld_event = rfid_handheld_event_model.find_or_initialize_by(device_code: "HH-01", epc_code: rfid_tag.epc_code, scanned_at: Time.current - 2.hours)
  handheld_event.operator_id = actor.id
  handheld_event.raw_payload = { vehicle_vin: "LVVDB21B0AA000001" }
  handheld_event.save!

  %w[created bound active].each_with_index do |action_type, index|
    lifecycle = rfid_tag_lifecycle_log_model.find_or_initialize_by(rfid_tag_id: rfid_tag.id, action_type: action_type)
    lifecycle.action_at = Time.current - (5 - index).hours
    lifecycle.action_by_id = actor.id
    lifecycle.note = "Seed lifecycle event #{action_type}"
    lifecycle.save!
  end
end

ActiveRecord::Base.transaction do
  default_tenant = Tenant.default_company!

  tenant_setting = default_tenant.tenant_setting || default_tenant.build_tenant_setting
  tenant_setting.initialize_defaults
  tenant_setting.company_name ||= default_tenant.name
  tenant_setting.save!

  cleanup_seeded_users!
  cleanup_roles!
  cleanup_menus!
  deduplicate_child_menus!

  roles_by_code = SYSTEM_ROLES.each_with_object({}) do |role_attrs, hash|
    role = Role.find_or_initialize_by(code: role_attrs[:code])
    role.name = role_attrs[:name]
    role.description = role_attrs[:description]
    role.status = 1 if role.respond_to?(:status=)
    role.is_system = true if role.respond_to?(:is_system=)
    role.active = true if role.respond_to?(:active=)
    role.save!
    hash[role.code] = role
  end

  admin_user = User.find_or_initialize_by(email: DEFAULT_ADMIN_EMAIL)
  admin_user.tenant = default_tenant
  admin_user.password = "password123!" if admin_user.new_record?
  admin_user.password_confirmation = "password123!" if admin_user.new_record?
  admin_user.name = "Administrator" if admin_user.name.blank?
  admin_user.role = "admin"
  admin_user.user_type = "admin"
  admin_user.status = "active"
  admin_user.active = true
  admin_user.phone ||= "0800000000"
  admin_user.employee_no ||= "ADM-001"
  admin_user.save!

  roles_by_code.values.each do |role|
    UserRole.find_or_create_by!(user: admin_user, role: role).update!(active: true)
  end

  seed_menu_tree!(MENU_TREE, roles_by_code.values)
  seed_master_data_foundation!(default_tenant)
seed_blueprint_master_data!(default_tenant)
  seed_phase_transactions!(admin_user)
  seed_governance_and_integration!(admin_user)

  cleanup_access_rows!
end
