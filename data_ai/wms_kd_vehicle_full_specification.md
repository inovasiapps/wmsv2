# WMS KD + Vehicle & Yard Management
## Full Functional, Data Dictionary, ERD, Menu, Form, Workflow, and Mobile Specification

---

## 1. Document Purpose

Dokumen ini adalah versi lengkap untuk menjadi dasar pembangunan aplikasi **WMS KD + Vehicle & Yard Management** yang terintegrasi dengan **SoW customer**, **mobile handheld app**, **supplier portal**, dan **integration layer**.

Dokumen ini ditujukan untuk:
- analisa bisnis
- desain database
- desain modul dan menu
- dasar ERD
- dasar data dictionary
- dasar pembuatan form
- dasar mockup UI/UX
- dasar pembuatan migration dan model
- dasar pembuatan prompt AI Builder
- dasar development web dan mobile

---

## 2. Product Definition

### 2.1 Product Name
**Automotive WMS KD + Vehicle & Yard Management Platform**

### 2.2 Main Scope
Sistem ini mencakup:
- WMS KD parts
- Vehicle inbound & outbound
- Yard management
- RFID & barcode process
- Production supply support
- Supplier delivery tracking
- Supplier invoicing
- Integration with DMS / SAP / TMS / FSSC / Production System
- Web admin
- Mobile handheld / tablet app

### 2.3 Main Business Entities
- KD Parts
- Packing List / Case Mark
- Warehouse
- Inventory
- Vehicle / VIN
- Yard Slot
- Outbound Order
- Supplier Delivery Update
- Carrier Invoice
- Integration Event

---

## 3. Solution Architecture

### 3.1 Layers
1. **Core WMS KD**
2. **Core Vehicle & Yard**
3. **SoW Business Process Extension**
4. **Integration Layer**
5. **Support & Governance Layer**
6. **Mobile / Handheld Layer**

### 3.2 Channels
- Web Admin / Supervisor / Manager
- Warehouse Handheld Mobile
- Yard Handheld Mobile
- PDI Tablet
- Supplier Portal Mobile/Web

---

## 4. Module Breakdown Final

### 4.1 Web Modules

#### A. Dashboard
- Executive Dashboard
- WMS Dashboard
- Vehicle Dashboard
- Yard Dashboard
- Supplier Dashboard
- Integration Dashboard

#### B. WMS KD
- Master Data
- Shipment & Packing
- Inbound
- Inventory
- Inventory Control
- Production Supply
- Reports

#### C. Vehicle & Yard
- Master Data
- Vehicle Inbound
- Yard Operations
- Inspection
- Outbound
- Reports

#### D. Supplier Portal
- Delivery Tracking
- Photo Update
- Carrier Confirmation
- Invoice Submission
- Invoice Status

#### E. Integration & Admin
- Integration Monitor
- API Logs
- Retry Center
- Reconciliation
- RFID Events
- Users
- Roles & Permissions
- Approval Matrix
- Numbering Rules
- Audit Trail
- Settings

### 4.2 Mobile Modules

#### Warehouse Handheld
- Receiving
- Putaway
- Unpacking
- Transfer
- Quick Stock Lookup
- Issue / Return

#### Yard Handheld
- VIN Verify
- RFID Bind
- Assign Slot
- Move Vehicle
- Stock Take
- Actual Outbound

#### PDI Tablet
- PDI Queue
- PDI Checklist
- Damage Capture
- Re-inspection
- Hold Request

#### Supplier Mobile
- Delivery Update
- Photo Upload
- Invoice Submit
- Invoice Tracking

---

## 5. Sidebar Final

```text
Dashboard
WMS KD
  - Dashboard
  - Master Data
  - Shipment & Packing
  - Inbound
  - Inventory
  - Inventory Control
  - Production Supply
  - Reports

Vehicle & Yard
  - Dashboard
  - Master Data
  - Vehicle Inbound
  - Yard Operations
  - Inspection
  - Outbound
  - Reports

Supplier Portal
  - Delivery Tracking
  - Photo Update
  - Invoice Submission
  - Invoice Status

Integration & Admin
  - Integration Monitor
  - Queue / Retry Center
  - RFID Events
  - API Logs
  - Users
  - Roles & Permissions
  - Approval Matrix
  - Numbering Rules
  - Audit Trail
  - Settings
```

---

## 6. Conceptual ERD

```text
USERS ---< USER_ROLES >--- ROLES ---< ROLE_PERMISSIONS >--- PERMISSIONS

SUPPLIERS ---< PART_SUPPLIER_MAPS >--- PARTS ---< INVENTORIES >--- WAREHOUSE_LOCATIONS
PARTS ---< PACKING_LIST_ITEMS >--- PACKING_LIST_HEADERS ---< KD_SHIPMENTS

RECEIPTS ---< RECEIPT_ITEMS >--- PARTS
RECEIPT_ITEMS ---< QC_INSPECTION_ITEMS >--- QC_INSPECTIONS
RECEIPT_ITEMS ---< PUTAWAY_ITEMS >--- PUTAWAYS
PARTS ---< INVENTORY_MOVEMENTS
WAREHOUSE_LOCATIONS ---< INVENTORY_MOVEMENTS

KITTING_ORDERS ---< KITTING_ORDER_ITEMS >--- PARTS
PICKING_LISTS ---< PICKING_LIST_ITEMS >--- PARTS
ISSUE_HEADERS ---< ISSUE_ITEMS >--- PARTS
PRODUCTION_RETURNS ---< PRODUCTION_RETURN_ITEMS >--- PARTS

VEHICLE_MODELS ---< VEHICLE_VARIANTS
VEHICLE_VARIANTS ---< VEHICLES >--- VEHICLE_COLORS
VEHICLES ---< VEHICLE_MOVEMENTS >--- YARD_SLOTS
VEHICLES ---< VEHICLE_PDIS
VEHICLES ---< VEHICLE_DAMAGES
VEHICLES ---< VEHICLE_HOLD_LOGS
VEHICLES ---< OUTBOUND_ORDER_ITEMS >--- OUTBOUND_ORDERS
VEHICLES ---< GATE_OUTS
VEHICLES ---< VIN_RFID_BINDINGS >--- RFID_TAGS

DEALERS ---< OUTBOUND_ORDERS
CAR_CARRIERS ---< OUTBOUND_ORDERS
OUTBOUND_ORDERS ---< DELIVERY_ORDERS
OUTBOUND_ORDERS ---< ACTUAL_OUTBOUNDS
OUTBOUND_ORDERS ---< BASTK_BATCHES

CAR_CARRIERS ---< CARRIER_INVOICE_HEADERS ---< CARRIER_INVOICE_ITEMS >--- VEHICLES

INTEGRATION_ENDPOINTS ---< INTEGRATION_JOBS ---< INTEGRATION_LOGS
```

---

## 7. Physical Domain Model

### 7.1 Common / Security Tables
- users
- roles
- permissions
- role_permissions
- user_roles
- approval_flows
- approval_steps
- approval_logs
- audit_logs
- attachments
- notifications
- number_sequences

### 7.2 WMS Master Tables
- part_categories
- uoms
- suppliers
- packaging_types
- parts
- part_supplier_maps
- warehouses
- warehouse_areas
- warehouse_zones
- warehouse_locations
- inventory_statuses
- qc_statuses
- production_lines
- reason_codes

### 7.3 WMS Transaction Tables
- kd_shipments
- packing_list_headers
- packing_list_items
- receipts
- receipt_items
- qc_inspections
- qc_inspection_items
- putaways
- putaway_items
- inventories
- inventory_lots
- inventory_movements
- transfers
- transfer_items
- stock_adjustments
- stock_adjustment_items
- cycle_counts
- cycle_count_items
- stock_opnames
- stock_opname_items
- kitting_orders
- kitting_order_items
- picking_lists
- picking_list_items
- issue_headers
- issue_items
- production_returns
- production_return_items
- cripple_products
- shortages
- part_trace_logs

### 7.4 Vehicle Master Tables
- vehicle_models
- vehicle_variants
- vehicle_colors
- vehicle_statuses
- hold_reasons
- damage_types
- inspection_templates
- inspection_template_items
- dealers
- car_carriers
- towing_companies
- destinations
- yard_areas
- yard_zones
- yard_slots
- yard_rules

### 7.5 Vehicle Transaction Tables
- vehicles
- vehicle_imports
- vehicle_handovers
- rfid_tags
- vin_rfid_bindings
- vehicle_inbounds
- vehicle_positionings
- vehicle_movements
- vehicle_status_logs
- vehicle_hold_logs
- vehicle_pdis
- vehicle_pdi_items
- vehicle_damages
- repair_requests
- repair_actions
- yard_stock_takes
- yard_stock_take_items
- vehicle_maintenance_logs
- outbound_requests
- outbound_orders
- outbound_order_items
- delivery_orders
- actual_outbounds
- gate_outs
- bastk_batches
- bastk_items

### 7.6 Supplier & Finance Tables
- supplier_delivery_updates
- supplier_delivery_photos
- carrier_confirmations
- carrier_invoice_headers
- carrier_invoice_items
- invoice_approval_logs
- oem_invoice_status_logs
- fssc_status_syncs

### 7.7 Integration Tables
- integration_endpoints
- integration_jobs
- integration_logs
- api_request_logs
- retry_queues
- hyvision_import_jobs
- dms_orders
- sap_sync_jobs
- tms_shipments
- fssc_status_jobs
- rfid_reader_events
- rfid_handheld_events
- rfid_tag_lifecycle_logs

### 7.8 Optional Snapshot Tables
- daily_stock_snapshots
- yard_occupancy_snapshots
- dashboard_cache_metrics

---

## 8. Detailed Data Dictionary

> Catatan: Semua tabel standar disarankan memiliki field umum:
- id
- uuid
- created_at
- updated_at
- deleted_at (soft delete, optional)
- created_by
- updated_by

### 8.1 users
| Field | Type | Notes |
|---|---|---|
| id | bigint | PK |
| uuid | string | unique |
| name | string | required |
| email | string | unique, required |
| encrypted_password | string | devise |
| phone | string | optional |
| user_type | string | internal, supplier, admin |
| company_id | bigint | optional |
| plant_id | bigint | optional |
| status | string | active, inactive, locked |
| last_login_at | datetime | optional |

### 8.2 roles
| Field | Type | Notes |
|---|---|---|
| id | bigint | PK |
| code | string | unique |
| name | string | required |
| description | text | optional |

### 8.3 permissions
| Field | Type | Notes |
|---|---|---|
| id | bigint | PK |
| module_code | string | required |
| action_code | string | required |
| name | string | required |

### 8.4 user_roles
| Field | Type | Notes |
|---|---|---|
| user_id | bigint | FK users |
| role_id | bigint | FK roles |

### 8.5 part_categories
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| description | text | optional |

### 8.6 uoms
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| description | text | optional |

### 8.7 suppliers
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| address | text | optional |
| contact_person | string | optional |
| phone | string | optional |
| email | string | optional |
| active | boolean | default true |

### 8.8 packaging_types
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| qty_per_box | decimal | optional |
| qty_per_pallet | decimal | optional |
| description | text | optional |

### 8.9 parts
| Field | Type | Notes |
|---|---|---|
| part_no | string | unique, required |
| part_name | string | required |
| part_alias | string | optional |
| category_id | bigint | FK |
| uom_id | bigint | FK |
| packaging_type_id | bigint | FK |
| barcode | string | indexed |
| qr_code | string | optional |
| lot_required | boolean | default false |
| serial_required | boolean | default false |
| shelf_life_days | integer | optional |
| min_stock | decimal | default 0 |
| max_stock | decimal | default 0 |
| safety_stock | decimal | default 0 |
| active | boolean | default true |

### 8.10 part_supplier_maps
| Field | Type | Notes |
|---|---|---|
| part_id | bigint | FK |
| supplier_id | bigint | FK |
| supplier_part_no | string | optional |
| is_primary | boolean | default false |

### 8.11 warehouses
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| warehouse_type | string | internal, external, transit, buffer |
| is_internal | boolean | default false |
| is_external | boolean | default false |
| address | text | optional |
| active | boolean | default true |

### 8.12 warehouse_areas
| Field | Type | Notes |
|---|---|---|
| warehouse_id | bigint | FK |
| code | string | unique per warehouse |
| name | string | required |
| area_type | string | transit, storage, unpacking, buffer |
| active | boolean | default true |

### 8.13 warehouse_zones
| Field | Type | Notes |
|---|---|---|
| warehouse_id | bigint | FK |
| area_id | bigint | FK |
| code | string | unique per warehouse |
| name | string | required |
| zone_type | string | rack, floor, staging |
| active | boolean | default true |

### 8.14 warehouse_locations
| Field | Type | Notes |
|---|---|---|
| warehouse_id | bigint | FK |
| area_id | bigint | FK |
| zone_id | bigint | FK |
| code | string | unique |
| rack_no | string | optional |
| row_no | string | optional |
| level_no | string | optional |
| bin_type | string | rack, floor, staging |
| capacity_qty | decimal | optional |
| capacity_volume | decimal | optional |
| active | boolean | default true |

### 8.15 inventory_statuses
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | available, blocked, qc, damaged, reserved |
| usable_flag | boolean | default true |

### 8.16 qc_statuses
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | pending, pass, partial, reject |

### 8.17 production_lines
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| active | boolean | default true |

### 8.18 reason_codes
| Field | Type | Notes |
|---|---|---|
| module | string | adjustment, hold, movement, damage |
| code | string | unique per module |
| name | string | required |
| active | boolean | default true |

### 8.19 kd_shipments
| Field | Type | Notes |
|---|---|---|
| shipment_no | string | unique |
| shipment_date | date | optional |
| vessel_name | string | optional |
| source_system | string | tms, manual, api |
| status | string | draft, imported, completed |

### 8.20 packing_list_headers
| Field | Type | Notes |
|---|---|---|
| shipment_id | bigint | FK |
| packing_list_no | string | unique |
| packing_date | date | optional |
| source_system | string | api, upload, manual |
| import_status | string | draft, parsed, validated, imported, failed |
| uploaded_by | bigint | FK users |

### 8.21 packing_list_items
| Field | Type | Notes |
|---|---|---|
| packing_list_header_id | bigint | FK |
| case_mark_no | string | indexed |
| parent_case_mark_no | string | optional |
| part_id | bigint | FK |
| part_no | string | denormalized |
| qty | decimal | required |
| uom | string | denormalized |
| packaging_level | string | parent, child |
| expected_location_code | string | optional |
| remarks | text | optional |

### 8.22 receipts
| Field | Type | Notes |
|---|---|---|
| receipt_no | string | unique |
| warehouse_id | bigint | FK |
| receipt_type | string | inbound_internal, inbound_external, transfer_in |
| source_type | string | shipment, packing_list, manual |
| source_ref_no | string | optional |
| supplier_id | bigint | FK |
| receipt_date | datetime | required |
| status | string | draft, receiving, qc_pending, completed, cancelled |
| received_by | bigint | FK users |

### 8.23 receipt_items
| Field | Type | Notes |
|---|---|---|
| receipt_id | bigint | FK |
| packing_list_item_id | bigint | FK |
| part_id | bigint | FK |
| case_mark_no | string | indexed |
| expected_qty | decimal | default 0 |
| received_qty | decimal | default 0 |
| damaged_qty | decimal | default 0 |
| shortage_qty | decimal | default 0 |
| qc_status_id | bigint | FK |
| inventory_status_id | bigint | FK |

### 8.24 qc_inspections
| Field | Type | Notes |
|---|---|---|
| qc_no | string | unique |
| receipt_id | bigint | FK |
| inspection_date | datetime | required |
| result | string | pass, partial, reject |
| inspector_id | bigint | FK users |
| remarks | text | optional |

### 8.25 qc_inspection_items
| Field | Type | Notes |
|---|---|---|
| qc_inspection_id | bigint | FK |
| receipt_item_id | bigint | FK |
| accepted_qty | decimal | default 0 |
| rejected_qty | decimal | default 0 |
| qc_status_id | bigint | FK |
| notes | text | optional |

### 8.26 putaways
| Field | Type | Notes |
|---|---|---|
| putaway_no | string | unique |
| warehouse_id | bigint | FK |
| putaway_date | datetime | required |
| status | string | draft, in_progress, completed, cancelled |
| performed_by | bigint | FK users |

### 8.27 putaway_items
| Field | Type | Notes |
|---|---|---|
| putaway_id | bigint | FK |
| receipt_item_id | bigint | FK |
| location_id | bigint | FK warehouse_locations |
| qty | decimal | required |
| case_mark_no | string | optional |

### 8.28 inventories
| Field | Type | Notes |
|---|---|---|
| part_id | bigint | FK |
| warehouse_id | bigint | FK |
| area_id | bigint | FK |
| zone_id | bigint | FK |
| location_id | bigint | FK |
| case_mark_no | string | indexed |
| lot_no | string | indexed |
| serial_no | string | optional |
| inventory_status_id | bigint | FK |
| qty_on_hand | decimal | default 0 |
| qty_available | decimal | default 0 |
| qty_reserved | decimal | default 0 |
| qty_blocked | decimal | default 0 |
| qty_damaged | decimal | default 0 |
| received_at | datetime | optional |
| expiry_date | date | optional |

### 8.29 inventory_lots
| Field | Type | Notes |
|---|---|---|
| inventory_id | bigint | FK |
| lot_no | string | indexed |
| mfg_date | date | optional |
| expiry_date | date | optional |
| qty | decimal | default 0 |

### 8.30 inventory_movements
| Field | Type | Notes |
|---|---|---|
| movement_no | string | unique |
| movement_type | string | receive, putaway, transfer, issue, return, adjust, block |
| reference_type | string | polymorphic type |
| reference_id | bigint | polymorphic id |
| part_id | bigint | FK |
| inventory_id | bigint | FK |
| source_warehouse_id | bigint | FK |
| source_location_id | bigint | FK |
| destination_warehouse_id | bigint | FK |
| destination_location_id | bigint | FK |
| case_mark_no | string | optional |
| lot_no | string | optional |
| qty | decimal | required |
| movement_at | datetime | required |
| performed_by | bigint | FK users |
| remarks | text | optional |

### 8.31 transfers
| Field | Type | Notes |
|---|---|---|
| transfer_no | string | unique |
| transfer_type | string | location, warehouse |
| transfer_date | datetime | required |
| status | string | draft, posted, cancelled |
| performed_by | bigint | FK users |

### 8.32 transfer_items
| Field | Type | Notes |
|---|---|---|
| transfer_id | bigint | FK |
| part_id | bigint | FK |
| source_location_id | bigint | FK |
| destination_location_id | bigint | FK |
| case_mark_no | string | optional |
| lot_no | string | optional |
| qty | decimal | required |

### 8.33 stock_adjustments
| Field | Type | Notes |
|---|---|---|
| adjustment_no | string | unique |
| warehouse_id | bigint | FK |
| adjustment_date | datetime | required |
| reason_code_id | bigint | FK |
| status | string | draft, submitted, approved, rejected, posted |
| requested_by | bigint | FK users |
| approved_by | bigint | FK users |

### 8.34 stock_adjustment_items
| Field | Type | Notes |
|---|---|---|
| stock_adjustment_id | bigint | FK |
| inventory_id | bigint | FK |
| system_qty | decimal | default 0 |
| actual_qty | decimal | default 0 |
| variance_qty | decimal | default 0 |
| remarks | text | optional |

### 8.35 cycle_counts
| Field | Type | Notes |
|---|---|---|
| count_no | string | unique |
| warehouse_id | bigint | FK |
| scope_type | string | warehouse, area, zone, location, part |
| scope_ref_id | bigint | optional |
| schedule_date | date | required |
| count_date | date | optional |
| status | string | scheduled, in_progress, submitted, approved, adjusted |
| created_by | bigint | FK users |

### 8.36 cycle_count_items
| Field | Type | Notes |
|---|---|---|
| cycle_count_id | bigint | FK |
| inventory_id | bigint | FK |
| system_qty | decimal | default 0 |
| counted_qty | decimal | default 0 |
| variance_qty | decimal | default 0 |
| recount_flag | boolean | default false |

### 8.37 stock_opnames
| Field | Type | Notes |
|---|---|---|
| opname_no | string | unique |
| warehouse_id | bigint | FK |
| start_date | datetime | required |
| end_date | datetime | optional |
| freeze_scope | string | all, zone, location, part |
| status | string | draft, freeze, counting, recount, approved, posted |
| variance_total | decimal | default 0 |
| created_by | bigint | FK users |
| approved_by | bigint | FK users |

### 8.38 stock_opname_items
| Field | Type | Notes |
|---|---|---|
| stock_opname_id | bigint | FK |
| inventory_id | bigint | FK |
| system_qty | decimal | default 0 |
| counted_qty | decimal | default 0 |
| variance_qty | decimal | default 0 |
| recount_count | integer | default 0 |

### 8.39 kitting_orders
| Field | Type | Notes |
|---|---|---|
| kitting_no | string | unique |
| request_no | string | optional |
| production_line_id | bigint | FK |
| schedule_date | date | required |
| kitting_type | string | per_order, per_shift, per_model, per_vehicle |
| status | string | draft, released, picking, partial, completed, issued |
| requested_by | bigint | FK users |
| approved_by | bigint | FK users |

### 8.40 kitting_order_items
| Field | Type | Notes |
|---|---|---|
| kitting_order_id | bigint | FK |
| part_id | bigint | FK |
| required_qty | decimal | default 0 |
| picked_qty | decimal | default 0 |
| shortage_qty | decimal | default 0 |
| status | string | open, partial, complete |

### 8.41 picking_lists
| Field | Type | Notes |
|---|---|---|
| picking_no | string | unique |
| kitting_order_id | bigint | FK |
| picking_date | datetime | required |
| status | string | draft, in_progress, completed |

### 8.42 picking_list_items
| Field | Type | Notes |
|---|---|---|
| picking_list_id | bigint | FK |
| part_id | bigint | FK |
| source_location_id | bigint | FK |
| suggested_qty | decimal | default 0 |
| picked_qty | decimal | default 0 |
| case_mark_no | string | optional |

### 8.43 issue_headers
| Field | Type | Notes |
|---|---|---|
| issue_no | string | unique |
| issue_date | datetime | required |
| production_line_id | bigint | FK |
| issue_type | string | kitting, direct, buffer |
| reference_no | string | optional |
| status | string | draft, posted, cancelled |
| issued_by | bigint | FK users |

### 8.44 issue_items
| Field | Type | Notes |
|---|---|---|
| issue_id | bigint | FK |
| part_id | bigint | FK |
| case_mark_no | string | optional |
| lot_no | string | optional |
| qty | decimal | required |
| source_location_id | bigint | FK |
| destination_line_id | bigint | FK production_lines |

### 8.45 production_returns
| Field | Type | Notes |
|---|---|---|
| return_no | string | unique |
| production_line_id | bigint | FK |
| return_date | datetime | required |
| status | string | draft, received, qc_pending, posted |
| returned_by | bigint | FK users |

### 8.46 production_return_items
| Field | Type | Notes |
|---|---|---|
| production_return_id | bigint | FK |
| part_id | bigint | FK |
| qty | decimal | required |
| return_condition | string | good, damaged, ng |
| target_location_id | bigint | FK |

### 8.47 cripple_products
| Field | Type | Notes |
|---|---|---|
| record_no | string | unique |
| receipt_item_id | bigint | FK |
| part_id | bigint | FK |
| qty | decimal | required |
| reason_code_id | bigint | FK |
| remarks | text | optional |

### 8.48 shortages
| Field | Type | Notes |
|---|---|---|
| shortage_no | string | unique |
| source_module | string | kitting, issue, stock_take |
| source_ref_id | bigint | optional |
| part_id | bigint | FK |
| required_qty | decimal | default 0 |
| available_qty | decimal | default 0 |
| shortage_qty | decimal | default 0 |
| status | string | open, monitored, closed |

### 8.49 part_trace_logs
| Field | Type | Notes |
|---|---|---|
| trace_no | string | unique |
| part_id | bigint | FK |
| case_mark_no | string | optional |
| lot_no | string | optional |
| source_module | string | receipt, putaway, issue, return |
| source_ref_id | bigint | optional |
| event_at | datetime | required |
| remarks | text | optional |

### 8.50 vehicle_models
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| brand | string | optional |
| body_type | string | sedan, suv, mpv |
| active | boolean | default true |

### 8.51 vehicle_variants
| Field | Type | Notes |
|---|---|---|
| model_id | bigint | FK |
| code | string | unique per model |
| name | string | required |
| engine_type | string | optional |
| transmission | string | optional |
| fuel_type | string | optional |
| active | boolean | default true |

### 8.52 vehicle_colors
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| color_hex | string | optional |
| active | boolean | default true |

### 8.53 vehicle_statuses
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | created, yard_in, parked, pdi, hold, ready, loaded, gate_out |
| sequence_no | integer | for flow ordering |

### 8.54 hold_reasons
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| active | boolean | default true |

### 8.55 damage_types
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| severity_default | string | minor, major, critical |
| active | boolean | default true |

### 8.56 inspection_templates
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| inspection_type | string | pdi, washing, repair_check |
| active | boolean | default true |

### 8.57 inspection_template_items
| Field | Type | Notes |
|---|---|---|
| inspection_template_id | bigint | FK |
| item_no | integer | ordering |
| item_name | string | required |
| mandatory_flag | boolean | default false |
| item_type | string | checkbox, text, photo |

### 8.58 dealers
| Field | Type | Notes |
|---|---|---|
| dealer_code | string | unique |
| dealer_name | string | required |
| address | text | optional |
| city | string | optional |
| province | string | optional |
| phone | string | optional |
| active | boolean | default true |

### 8.59 car_carriers
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| phone | string | optional |
| email | string | optional |
| active | boolean | default true |

### 8.60 towing_companies
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| active | boolean | default true |

### 8.61 destinations
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| destination_type | string | dealer, event, internal |
| address | text | optional |

### 8.62 yard_areas
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| area_type | string | temp_vdc, yard, handal, repair |
| capacity_unit | integer | optional |
| active | boolean | default true |

### 8.63 yard_zones
| Field | Type | Notes |
|---|---|---|
| yard_area_id | bigint | FK |
| code | string | unique per area |
| name | string | required |
| zone_type | string | storage, staging, loading |
| capacity_unit | integer | optional |
| active | boolean | default true |

### 8.64 yard_slots
| Field | Type | Notes |
|---|---|---|
| yard_area_id | bigint | FK |
| yard_zone_id | bigint | FK |
| slot_code | string | unique |
| row_no | string | optional |
| column_no | string | optional |
| slot_type | string | single, double, staging |
| capacity_unit | integer | default 1 |
| occupied_unit | integer | default 0 |
| active | boolean | default true |

### 8.65 yard_rules
| Field | Type | Notes |
|---|---|---|
| rule_code | string | unique |
| yard_area_id | bigint | FK |
| model_id | bigint | optional FK |
| variant_id | bigint | optional FK |
| priority_no | integer | default 0 |
| storage_constraint | text | optional |
| active | boolean | default true |

### 8.66 vehicles
| Field | Type | Notes |
|---|---|---|
| vin | string | unique |
| engine_no | string | optional |
| model_id | bigint | FK |
| variant_id | bigint | FK |
| color_id | bigint | FK |
| production_date | date | optional |
| source_line_id | bigint | FK production_lines |
| current_status_id | bigint | FK vehicle_statuses |
| current_yard_slot_id | bigint | FK yard_slots |
| hold_flag | boolean | default false |
| washing_status | string | pending, done |
| pdi_status | string | pending, pass, fail |
| outbound_status | string | none, planned, outbound, gate_out |
| active | boolean | default true |

### 8.67 vehicle_imports
| Field | Type | Notes |
|---|---|---|
| batch_no | string | unique |
| source_system | string | hyvision, manual |
| import_date | datetime | required |
| total_rows | integer | default 0 |
| success_rows | integer | default 0 |
| failed_rows | integer | default 0 |
| status | string | queued, processed, failed |

### 8.68 vehicle_handovers
| Field | Type | Notes |
|---|---|---|
| handover_no | string | unique |
| vehicle_id | bigint | FK |
| handover_date | datetime | required |
| source_line_id | bigint | FK |
| received_by | bigint | FK users |
| status | string | handed_over, received |

### 8.69 rfid_tags
| Field | Type | Notes |
|---|---|---|
| epc_code | string | unique |
| tag_code | string | unique |
| tag_type | string | vehicle, gate, handheld |
| status | string | new, assigned, active, inactive, lost |
| activated_at | datetime | optional |
| deactivated_at | datetime | optional |

### 8.70 vin_rfid_bindings
| Field | Type | Notes |
|---|---|---|
| vehicle_id | bigint | FK |
| rfid_tag_id | bigint | FK |
| bind_date | datetime | required |
| bind_by | bigint | FK users |
| active_flag | boolean | default true |

### 8.71 vehicle_inbounds
| Field | Type | Notes |
|---|---|---|
| inbound_no | string | unique |
| vehicle_id | bigint | FK |
| inbound_date | datetime | required |
| inbound_type | string | production, transfer, return |
| target_area_id | bigint | FK yard_areas |
| status | string | pending_slot, parked, cancelled |

### 8.72 vehicle_positionings
| Field | Type | Notes |
|---|---|---|
| positioning_no | string | unique |
| vehicle_id | bigint | FK |
| slot_id | bigint | FK yard_slots |
| positioned_at | datetime | required |
| positioned_by | bigint | FK users |

### 8.73 vehicle_movements
| Field | Type | Notes |
|---|---|---|
| movement_no | string | unique |
| vehicle_id | bigint | FK |
| source_slot_id | bigint | FK |
| destination_slot_id | bigint | FK |
| movement_reason | string | relocation, pdi, loading, repair |
| moved_at | datetime | required |
| moved_by | bigint | FK users |
| remarks | text | optional |

### 8.74 vehicle_status_logs
| Field | Type | Notes |
|---|---|---|
| vehicle_id | bigint | FK |
| from_status_id | bigint | FK vehicle_statuses |
| to_status_id | bigint | FK vehicle_statuses |
| changed_at | datetime | required |
| changed_by | bigint | FK users |
| remarks | text | optional |

### 8.75 vehicle_hold_logs
| Field | Type | Notes |
|---|---|---|
| vehicle_id | bigint | FK |
| hold_reason_id | bigint | FK |
| hold_status | string | hold, released |
| hold_at | datetime | optional |
| hold_by | bigint | FK users |
| released_at | datetime | optional |
| released_by | bigint | FK users |
| remarks | text | optional |

### 8.76 vehicle_pdis
| Field | Type | Notes |
|---|---|---|
| pdi_no | string | unique |
| vehicle_id | bigint | FK |
| template_id | bigint | FK inspection_templates |
| result | string | pass, fail, partial |
| washing_status | string | pending, done |
| checked_at | datetime | required |
| checked_by | bigint | FK users |
| remarks | text | optional |

### 8.77 vehicle_pdi_items
| Field | Type | Notes |
|---|---|---|
| vehicle_pdi_id | bigint | FK |
| inspection_template_item_id | bigint | FK |
| result_value | string | yes/no/text |
| note | text | optional |

### 8.78 vehicle_damages
| Field | Type | Notes |
|---|---|---|
| damage_no | string | unique |
| vehicle_id | bigint | FK |
| damage_type_id | bigint | FK |
| location_on_vehicle | string | required |
| severity | string | minor, major, critical |
| photo_count | integer | default 0 |
| status | string | open, repair, closed |
| reported_at | datetime | required |
| reported_by | bigint | FK users |
| remarks | text | optional |

### 8.79 repair_requests
| Field | Type | Notes |
|---|---|---|
| repair_no | string | unique |
| vehicle_damage_id | bigint | FK |
| request_date | datetime | required |
| repair_status | string | open, in_progress, done |
| requested_by | bigint | FK users |

### 8.80 repair_actions
| Field | Type | Notes |
|---|---|---|
| repair_request_id | bigint | FK |
| action_date | datetime | required |
| action_note | text | required |
| repaired_by | bigint | FK users |
| status | string | in_progress, done |

### 8.81 yard_stock_takes
| Field | Type | Notes |
|---|---|---|
| stock_take_no | string | unique |
| yard_area_id | bigint | FK |
| stock_take_date | datetime | required |
| method | string | handheld_rfid, manual |
| status | string | draft, counting, reconciled, posted |
| performed_by | bigint | FK users |

### 8.82 yard_stock_take_items
| Field | Type | Notes |
|---|---|---|
| yard_stock_take_id | bigint | FK |
| vehicle_id | bigint | FK |
| system_slot_id | bigint | FK |
| scanned_slot_id | bigint | FK |
| variance_flag | boolean | default false |

### 8.83 vehicle_maintenance_logs
| Field | Type | Notes |
|---|---|---|
| vehicle_id | bigint | FK |
| maintenance_type | string | periodic, battery, wash |
| maintenance_date | datetime | required |
| note | text | optional |
| performed_by | bigint | FK users |

### 8.84 outbound_requests
| Field | Type | Notes |
|---|---|---|
| request_no | string | unique |
| request_source | string | dms, manual, media |
| request_date | datetime | required |
| sales_order_no | string | optional |
| dealer_id | bigint | FK |
| status | string | received, planning, closed |

### 8.85 outbound_orders
| Field | Type | Notes |
|---|---|---|
| outbound_no | string | unique |
| outbound_type | string | sales_order, media, manual |
| request_source | string | dms, manual |
| dealer_id | bigint | FK |
| carrier_id | bigint | FK car_carriers |
| destination_id | bigint | FK destinations |
| outbound_date | datetime | optional |
| status | string | draft, planned, picking, loaded, outbound, closed |
| sales_order_no | string | optional |
| delivery_order_no | string | optional |
| created_by | bigint | FK users |

### 8.86 outbound_order_items
| Field | Type | Notes |
|---|---|---|
| outbound_order_id | bigint | FK |
| vehicle_id | bigint | FK |
| vin | string | denormalized |
| sequence_no | integer | optional |
| pick_status | string | pending, picked |
| load_status | string | pending, loaded |
| outbound_status | string | pending, actual_outbound |

### 8.87 delivery_orders
| Field | Type | Notes |
|---|---|---|
| delivery_order_no | string | unique |
| outbound_order_id | bigint | FK |
| issue_date | datetime | required |
| status | string | issued, confirmed, closed |

### 8.88 actual_outbounds
| Field | Type | Notes |
|---|---|---|
| actual_outbound_no | string | unique |
| outbound_order_id | bigint | FK |
| actual_outbound_date | datetime | required |
| carrier_id | bigint | FK |
| gate_no | string | optional |
| confirmed_by | bigint | FK users |
| remarks | text | optional |

### 8.89 gate_outs
| Field | Type | Notes |
|---|---|---|
| gate_out_no | string | unique |
| vehicle_id | bigint | FK |
| outbound_order_id | bigint | FK |
| gate_out_date | datetime | required |
| gate_no | string | optional |
| confirmed_by | bigint | FK users |

### 8.90 bastk_batches
| Field | Type | Notes |
|---|---|---|
| bastk_batch_no | string | unique |
| outbound_order_id | bigint | FK |
| printed_at | datetime | optional |
| printed_by | bigint | FK users |
| print_count | integer | default 0 |

### 8.91 bastk_items
| Field | Type | Notes |
|---|---|---|
| bastk_batch_id | bigint | FK |
| vehicle_id | bigint | FK |
| vin | string | denormalized |

### 8.92 supplier_delivery_updates
| Field | Type | Notes |
|---|---|---|
| delivery_no | string | indexed |
| carrier_id | bigint | FK |
| outbound_order_id | bigint | FK |
| pickup_date | datetime | optional |
| receiving_date | datetime | optional |
| status | string | on_delivery, received, completed |
| final_submit_flag | boolean | default false |
| submitted_by | bigint | FK users |

### 8.93 supplier_delivery_photos
| Field | Type | Notes |
|---|---|---|
| supplier_delivery_update_id | bigint | FK |
| photo_type | string | unit, bastk, accessory |
| attachment_id | bigint | FK attachments |

### 8.94 carrier_confirmations
| Field | Type | Notes |
|---|---|---|
| outbound_order_id | bigint | FK |
| carrier_id | bigint | FK |
| confirm_status | string | pending, confirmed, rejected |
| confirmed_at | datetime | optional |
| note | text | optional |

### 8.95 carrier_invoice_headers
| Field | Type | Notes |
|---|---|---|
| invoice_no | string | unique |
| carrier_id | bigint | FK |
| invoice_date | date | required |
| tax_base_amount | decimal | default 0 |
| vat_amount | decimal | default 0 |
| withholding_amount | decimal | default 0 |
| total_amount | decimal | default 0 |
| payment_status | string | submitted, processed, paid, completed |
| fssc_no | string | optional |
| status | string | draft, submitted, approved, rejected, paid |
| submitted_by | bigint | FK users |

### 8.96 carrier_invoice_items
| Field | Type | Notes |
|---|---|---|
| carrier_invoice_header_id | bigint | FK |
| vehicle_id | bigint | FK |
| outbound_order_id | bigint | FK |
| vin | string | denormalized |
| dealer_id | bigint | FK |
| shipping_fee | decimal | default 0 |
| remarks | text | optional |

### 8.97 invoice_approval_logs
| Field | Type | Notes |
|---|---|---|
| carrier_invoice_header_id | bigint | FK |
| action | string | submit, approve, reject, pay |
| action_at | datetime | required |
| action_by | bigint | FK users |
| remarks | text | optional |

### 8.98 oem_invoice_status_logs
| Field | Type | Notes |
|---|---|---|
| carrier_invoice_header_id | bigint | FK |
| old_status | string | optional |
| new_status | string | processed, paid, completed |
| fssc_no | string | optional |
| changed_at | datetime | required |
| changed_by | bigint | FK users |

### 8.99 fssc_status_syncs
| Field | Type | Notes |
|---|---|---|
| carrier_invoice_header_id | bigint | FK |
| request_payload | json | optional |
| response_payload | json | optional |
| sync_status | string | queued, success, failed |
| synced_at | datetime | optional |

### 8.100 integration_endpoints
| Field | Type | Notes |
|---|---|---|
| code | string | unique |
| name | string | required |
| endpoint_type | string | dms, sap, tms, fssc, hyvision, rfid |
| url | string | required |
| method | string | GET, POST, PUT |
| active | boolean | default true |

### 8.101 integration_jobs
| Field | Type | Notes |
|---|---|---|
| endpoint_id | bigint | FK |
| integration_type | string | outbound_push, vin_import, invoice_sync |
| source_module | string | vehicle, supplier, wms |
| payload_ref | string | optional |
| request_payload | json | optional |
| response_payload | json | optional |
| status | string | queued, processing, success, failed, retry |
| retry_count | integer | default 0 |
| next_retry_at | datetime | optional |

### 8.102 integration_logs
| Field | Type | Notes |
|---|---|---|
| integration_job_id | bigint | FK |
| log_type | string | request, response, error |
| log_message | text | optional |
| logged_at | datetime | required |

### 8.103 api_request_logs
| Field | Type | Notes |
|---|---|---|
| source_system | string | required |
| endpoint | string | required |
| request_method | string | required |
| request_payload | json | optional |
| response_code | integer | optional |
| response_body | json | optional |
| requested_at | datetime | required |

### 8.104 retry_queues
| Field | Type | Notes |
|---|---|---|
| source_module | string | required |
| source_ref_id | bigint | optional |
| retry_type | string | integration, sync, document |
| status | string | pending, retrying, done, failed |
| retry_count | integer | default 0 |
| next_retry_at | datetime | optional |

### 8.105 rfid_reader_events
| Field | Type | Notes |
|---|---|---|
| reader_code | string | required |
| epc_code | string | indexed |
| read_at | datetime | required |
| area_code | string | optional |
| zone_code | string | optional |
| raw_payload | json | optional |

### 8.106 rfid_handheld_events
| Field | Type | Notes |
|---|---|---|
| device_code | string | required |
| epc_code | string | indexed |
| scanned_at | datetime | required |
| operator_id | bigint | FK users |
| raw_payload | json | optional |

### 8.107 rfid_tag_lifecycle_logs
| Field | Type | Notes |
|---|---|---|
| rfid_tag_id | bigint | FK |
| action_type | string | created, bound, unbound, lost, inactive |
| action_at | datetime | required |
| action_by | bigint | FK users |
| note | text | optional |

---

## 9. Validation Rules

### 9.1 WMS Rules
- part_no harus unik
- warehouse location code harus unik
- case_mark_no harus tervalidasi ke packing list bila source dari import
- lot wajib diisi jika `parts.lot_required = true`
- serial wajib diisi jika `parts.serial_required = true`
- blocked stock tidak boleh issue
- qty movement tidak boleh minus
- adjustment wajib approval bila variance di atas threshold
- stock opname posting hanya boleh setelah recount selesai

### 9.2 Vehicle Rules
- VIN wajib unik
- hanya boleh ada satu RFID aktif per VIN
- slot tidak boleh over capacity
- unit hold tidak boleh actual outbound
- unit fail PDI tidak boleh ready outbound
- actual outbound harus mengisi outbound date dan gate out confirmation

### 9.3 Supplier Rules
- supplier hanya boleh akses data carrier sendiri
- final submit mengunci data update
- invoice harus punya minimal 1 vehicle/VIN
- VAT dan withholding otomatis dihitung

### 9.4 Integration Rules
- semua sync harus punya request log dan response log
- failed sync masuk retry queue
- retry punya maksimum count tertentu
- reconciliation report wajib tersedia

---

## 10. Suggested Indexes

### WMS
- parts(part_no)
- parts(barcode)
- packing_list_items(case_mark_no)
- receipts(receipt_no)
- receipt_items(case_mark_no)
- inventories(part_id, location_id, inventory_status_id)
- inventories(case_mark_no)
- inventories(lot_no)
- inventory_movements(movement_no)
- inventory_movements(part_id, movement_at)

### Vehicle
- vehicles(vin) unique
- rfid_tags(epc_code) unique
- vin_rfid_bindings(vehicle_id, active_flag)
- yard_slots(slot_code) unique
- vehicle_movements(vehicle_id, moved_at)
- outbound_orders(outbound_no)
- gate_outs(vehicle_id, gate_out_date)

### Supplier / Finance
- carrier_invoice_headers(invoice_no) unique
- supplier_delivery_updates(delivery_no)

### Integration
- integration_jobs(status, next_retry_at)
- api_request_logs(source_system, requested_at)
- rfid_reader_events(epc_code, read_at)

---

## 11. Status Workflow

### 11.1 Receipt Status
- draft
- receiving
- qc_pending
- completed
- cancelled

### 11.2 QC Status
- pending
- pass
- partial
- reject

### 11.3 Putaway Status
- draft
- in_progress
- completed
- cancelled

### 11.4 Inventory Status
- available
- reserved
- blocked
- damaged
- qc_hold
- returned
- scrapped

### 11.5 Kitting Status
- draft
- released
- picking
- partial
- completed
- issued
- cancelled

### 11.6 Vehicle Status
- created
- imported
- yard_in
- parked
- pending_inspection
- in_inspection
- hold
- repair
- ready
- assigned
- loaded
- gate_out

### 11.7 Outbound Order Status
- draft
- planned
- picking
- loaded
- outbound
- closed
- cancelled

### 11.8 Supplier Delivery Status
- on_delivery
- received
- completed
- locked

### 11.9 Invoice Status
- draft
- submitted
- approved
- rejected
- processed
- paid
- completed

### 11.10 Integration Status
- queued
- processing
- success
- failed
- retry
- cancelled

---

## 12. Menu-to-Table Mapping

### 12.1 WMS KD > Master Data > Parts
- parts
- part_categories
- uoms
- packaging_types
- part_supplier_maps

### 12.2 WMS KD > Shipment & Packing
- kd_shipments
- packing_list_headers
- packing_list_items

### 12.3 WMS KD > Inbound > Receiving
- receipts
- receipt_items

### 12.4 WMS KD > Inbound > QC
- qc_inspections
- qc_inspection_items

### 12.5 WMS KD > Inbound > Putaway
- putaways
- putaway_items
- inventories
- inventory_movements

### 12.6 WMS KD > Inventory
- inventories
- inventory_lots
- inventory_movements
- transfers
- transfer_items

### 12.7 WMS KD > Inventory Control
- cycle_counts
- cycle_count_items
- stock_opnames
- stock_opname_items
- stock_adjustments
- stock_adjustment_items

### 12.8 WMS KD > Production Supply
- kitting_orders
- kitting_order_items
- picking_lists
- picking_list_items
- issue_headers
- issue_items
- production_returns
- production_return_items
- shortages
- cripple_products
- part_trace_logs

### 12.9 Vehicle & Yard > Master Data
- vehicle_models
- vehicle_variants
- vehicle_colors
- vehicle_statuses
- hold_reasons
- damage_types
- inspection_templates
- inspection_template_items
- dealers
- car_carriers
- yard_areas
- yard_zones
- yard_slots
- yard_rules

### 12.10 Vehicle & Yard > Vehicle Inbound
- vehicle_imports
- vehicle_handovers
- vehicles
- vehicle_inbounds
- vin_rfid_bindings
- rfid_tags

### 12.11 Vehicle & Yard > Yard Operations
- vehicle_positionings
- vehicle_movements
- yard_stock_takes
- yard_stock_take_items
- vehicle_maintenance_logs

### 12.12 Vehicle & Yard > Inspection
- vehicle_pdis
- vehicle_pdi_items
- vehicle_damages
- repair_requests
- repair_actions
- vehicle_hold_logs

### 12.13 Vehicle & Yard > Outbound
- outbound_requests
- outbound_orders
- outbound_order_items
- delivery_orders
- actual_outbounds
- gate_outs
- bastk_batches
- bastk_items

### 12.14 Supplier Portal
- supplier_delivery_updates
- supplier_delivery_photos
- carrier_confirmations
- carrier_invoice_headers
- carrier_invoice_items
- invoice_approval_logs
- oem_invoice_status_logs
- fssc_status_syncs

### 12.15 Integration & Admin
- users
- roles
- permissions
- approval_flows
- approval_steps
- approval_logs
- audit_logs
- number_sequences
- integration_endpoints
- integration_jobs
- integration_logs
- api_request_logs
- retry_queues
- rfid_reader_events
- rfid_handheld_events
- rfid_tag_lifecycle_logs

---

## 13. Field-by-Form Specification

### 13.1 Part Form
- Part No
- Part Name
- Alias
- Category
- UOM
- Packaging Type
- Barcode
- Lot Required
- Serial Required
- Shelf Life
- Min Stock
- Max Stock
- Safety Stock
- Active

### 13.2 Packing List Import Form
- Shipment No
- Packing List No
- Packing Date
- Source System
- Upload File
- Validation Result

### 13.3 Receiving Form
- Receipt No
- Warehouse
- Supplier
- Receipt Date
- Source Ref
- Scan Case Mark
- Scan Part
- Qty Received
- Damaged Qty
- Remarks

### 13.4 QC Form
- QC No
- Receipt Item
- Result
- Accepted Qty
- Rejected Qty
- QC Notes

### 13.5 Putaway Form
- Putaway No
- Receipt Ref
- Suggested Location
- Scan Case Mark
- Scan Destination Bin
- Qty

### 13.6 Transfer Form
- Transfer No
- Type
- Source Location
- Destination Location
- Part
- Case Mark
- Lot
- Qty
- Reason

### 13.7 Adjustment Form
- Adjustment No
- Warehouse
- Adjustment Date
- Reason
- Inventory Ref
- System Qty
- Actual Qty
- Variance
- Notes

### 13.8 Cycle Count Form
- Count No
- Warehouse
- Scope Type
- Scope Ref
- Schedule Date
- Count Result Lines

### 13.9 Stock Opname Form
- Opname No
- Warehouse
- Freeze Scope
- Start Date
- End Date
- Recount Threshold

### 13.10 Kitting Form
- Kitting No
- Production Line
- Schedule Date
- Kitting Type
- Part Lines
- Required Qty

### 13.11 Issue Form
- Issue No
- Issue Date
- Production Line
- Issue Type
- Scan Bin
- Scan Part
- Qty

### 13.12 Vehicle Import Form
- Batch No
- Import Date
- Source System
- File / API Trigger

### 13.13 RFID Bind Form
- VIN
- RFID EPC
- Bind Date

### 13.14 Yard Positioning Form
- VIN
- Suggested Slot
- Scan Slot
- Confirm Position

### 13.15 Move Vehicle Form
- VIN
- Source Slot
- Destination Slot
- Reason
- Remarks

### 13.16 PDI Form
- VIN
- Template
- Checklist Items
- Washing Status
- Result
- Notes
- Photo Upload

### 13.17 Damage Form
- VIN
- Damage Type
- Location on Vehicle
- Severity
- Photo Upload
- Notes

### 13.18 Outbound Order Form
- Outbound Type
- Dealer
- Carrier
- Destination
- Sales Order No
- VIN Selection

### 13.19 Actual Outbound Form
- Outbound No
- Carrier
- Gate
- Scan VIN
- Confirm Outbound

### 13.20 Supplier Delivery Update Form
- Delivery No
- Pickup Date
- Receiving Date
- Photo Unit
- Photo BASTK
- Photo Accessories
- Status
- Final Submit

### 13.21 Carrier Invoice Form
- Invoice No
- Invoice Date
- Carrier
- VIN List
- Dealer Auto Display
- Shipping Fee
- VAT
- WHT
- Upload Invoice Scan

---

## 14. Page / Screen Inventory

### 14.1 Web Screens
- Login
- Dashboard Executive
- Dashboard WMS
- Dashboard Vehicle
- Dashboard Supplier
- Part Master List / Add / Edit / Show
- Supplier Master List / Add / Edit / Show
- Warehouse Master List / Add / Edit / Show
- Location Master List / Add / Edit / Show
- Packing List Import
- Packing List Detail
- Receipt List / Add / Edit / Show
- QC List / Form
- Putaway List / Form
- Stock Overview
- Stock Detail
- Stock Movement History
- Transfer Form
- Adjustment Form
- Cycle Count Form
- Stock Opname Form
- Kitting Order List / Form
- Picking List Screen
- Issue Form
- Production Return Form
- Shortage Monitor
- Vehicle Model List / Form
- Yard Area / Zone / Slot Screens
- Vehicle Import Screen
- VIN Verify & RFID Bind Screen
- Vehicle Positioning Screen
- Yard Layout Map
- Vehicle Move Screen
- Vehicle Search Screen
- PDI Queue / Form
- Damage Form
- Hold / Release Form
- Outbound Order List / Form
- Delivery Order Screen
- Actual Outbound Screen
- Gate Out Screen
- BASTK Print Screen
- Supplier Delivery Tracking Screen
- Carrier Invoice Submission Screen
- Invoice Status Screen
- Integration Monitor
- Retry Center
- API Logs
- RFID Event Viewer
- User List / Role / Permission Screens
- Approval Matrix Screen
- Number Sequence Screen
- Audit Trail Screen

### 14.2 Mobile Screens
- Mobile Login
- Warehouse Dashboard
- Receive Screen
- Putaway Screen
- Unpacking Screen
- Transfer Screen
- Quick Stock Lookup
- Yard Dashboard
- VIN Verify Screen
- RFID Bind Screen
- Assign Slot Screen
- Move Vehicle Screen
- Stock Take Screen
- Actual Outbound Screen
- PDI Queue
- PDI Form
- Damage Form
- Supplier Delivery Update
- Supplier Invoice Submit
- Supplier Invoice Status

---

## 15. Mobile UX Guidelines

### 15.1 Warehouse Handheld
- large scan input
- minimum typing
- vertical buttons
- high contrast status colors
- auto focus after scan
- offline queue optional

### 15.2 Yard Handheld
- VIN scan fast action
- slot scan mandatory
- movement confirmation before post
- RFID status shown clearly

### 15.3 PDI Tablet
- checklist-centric UI
- photo upload visible
- pass/fail large buttons
- damage shortcut from PDI

### 15.4 Supplier Mobile
- very simple form
- step-by-step update
- attachment preview
- invoice amount auto-calc

---

## 16. Business Process Summary

### 16.1 KD Parts Flow
1. Import packing list
2. Receipt / unloading
3. QC if needed
4. Putaway to location
5. Unpacking if required
6. Inventory available
7. Transfer / move / block if needed
8. Kitting & issue to production
9. Return & reconcile
10. Count / opname / adjustment

### 16.2 Vehicle Flow
1. Import VIN from production system
2. Verify VIN
3. Bind RFID
4. Vehicle inbound to yard
5. Assign slot based on rule
6. PDI / damage / hold
7. Vehicle ready
8. Create outbound order
9. Pick / load / actual outbound
10. Gate out and BASTK

### 16.3 Supplier Flow
1. Supplier receives delivery info
2. Updates pickup / receiving / photos
3. Final submit locks update
4. Supplier submits invoice
5. OEM reviews invoice
6. Finance updates processed / paid / completed

### 16.4 Integration Flow
- Hyvision → Vehicle Import
- DMS → Outbound Order
- SAP ↔ VIN / status sync
- TMS ↔ shipment reference
- FSSC ↔ invoice status sync
- RFID middleware → reader events

---

## 17. Non-Functional Requirements

- role-based access control
- audit trail on all key transactions
- mobile friendly
- scanner friendly
- RFID compatible
- scalable to multi-warehouse / multi-yard
- integration retry mechanism
- API logging
- data encryption in transit
- soft delete on critical master data
- export to Excel/PDF
- dashboard performance target under agreed threshold

---

## 18. Recommended Tech Stack

### Web
- Ruby 3.4.x
- Rails 7/8
- MariaDB / MySQL
- Bootstrap 5
- jQuery
- DataTables
- Select2
- Daterangepicker

### Background Jobs
- Redis
- Sidekiq

### Auth & Access
- Devise
- CanCanCan
- acts_as_tenant if multi-company

### Storage
- ActiveStorage / S3 compatible

### Mobile
- PWA for rapid rollout
- or Flutter for stronger handheld / offline / device integration

### Reporting
- server-side export
- optional materialized snapshots

---

## 19. Implementation Phases

### Phase 1
- auth
- users / roles
- master data WMS
- master data vehicle / yard

### Phase 2
- packing list import
- receipt
- QC
- putaway
- inventory overview
- movement

### Phase 3
- transfer
- adjustment
- cycle count
- stock opname

### Phase 4
- kitting
- issue
- return
- shortage monitor

### Phase 5
- VIN import
- RFID bind
- yard positioning
- yard movement
- vehicle search

### Phase 6
- PDI
- damage
- hold / release
- yard stock take

### Phase 7
- outbound order
- actual outbound
- gate out
- BASTK

### Phase 8
- supplier portal
- invoice submission
- invoice status

### Phase 9
- DMS / SAP / TMS / FSSC / RFID integration
- integration dashboard
- reconciliation

---

## 20. Development Deliverables Checklist

### Functional
- module list
- menu list
- screen list
- workflow diagram
- approval matrix

### Data
- ERD
- data dictionary
- migration list
- seed master list
- opening balance template

### UI/UX
- desktop mockup
- mobile mockup
- component library

### Technical
- API contract
- integration mapping
- retry logic design
- logging design
- job queue design

### Operational
- SOP receiving
- SOP putaway
- SOP stock opname
- SOP vehicle inbound
- SOP PDI
- SOP outbound
- SOP supplier invoice
- admin manual
- user manual

---

## 21. AI Builder Notes

Untuk AI Builder, sistem harus digenerate dengan prinsip berikut:
- modules must be separated by domain
- service objects for transactional posting
- list pages use server-side pagination
- inventory posting must always generate movement logs
- vehicle status changes must always generate status logs
- integration actions must always generate job + log records
- soft-delete only for master data, not for transaction history
- audit trail required for adjustment, stock opname, hold/release, actual outbound, invoice status
- barcode and RFID flow must support mobile-first screens

---

## 22. Suggested Next Artifacts

Setelah dokumen ini, artefak teknis berikutnya yang ideal adalah:
1. migration blueprint per table
2. seed master data blueprint
3. Rails model relation blueprint
4. controller/service blueprint per module
5. API spec for integration
6. AI Builder super prompt for web + mobile

---

## 23. Conclusion

Dokumen ini adalah spesifikasi lengkap awal yang dapat dipakai sebagai dasar kuat untuk membangun aplikasi:
- WMS KD
- Vehicle Management
- Yard Management
- Supplier Portal
- Invoicing
- Integration Platform
- Mobile Handheld App

Dokumen ini sudah cukup untuk masuk ke tahap:
- finalisasi ERD
- pembuatan migration
- pembuatan mockup detail
- pembuatan prompt AI Builder
- pembuatan backlog sprint development

