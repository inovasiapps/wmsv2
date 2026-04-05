# WMS KD + Vehicle & Yard Management
## Database Design, ERD, Web Mockup, and Mobile Mockup

Dokumen ini merupakan lanjutan desain yang memuat:
- design database
- ERD konseptual
- relasi domain utama
- daftar tabel inti dan field penting
- sidebar final aplikasi
- mockup setiap menu utama web
- mockup mobile per peran

Dokumen ini disusun dengan pendekatan:
1. Core WMS KD
2. Core Vehicle & Yard
3. SoW Extension
4. Integration & Support
5. Web Mockup
6. Mobile Mockup

---

# 1. Arsitektur modul final

## A. Core WMS KD
- Master Data
- Shipment & Packing
- Inbound
- Inventory
- Inventory Control
- Production Supply
- Reports

## B. Core Vehicle & Yard
- Master Data
- Vehicle Inbound
- Yard Operations
- Inspection
- Outbound
- Reports

## C. Supplier & Finance
- Supplier Portal
- Delivery Tracking
- Invoice Submission
- Invoice Status

## D. Integration & Admin
- Integration Monitor
- Queue / Retry Center
- API Logs
- RFID Events
- Users / Roles
- Approval Matrix
- Audit Trail
- Numbering

---

# 2. Design database — domain utama

Database disarankan dibagi menjadi 8 domain besar.

## 2.1 Common / Security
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

## 2.2 WMS Master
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

## 2.3 WMS Transaction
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

## 2.4 Vehicle Master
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

## 2.5 Vehicle Transaction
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

## 2.6 Supplier & Finance
- supplier_delivery_updates
- supplier_delivery_photos
- carrier_confirmations
- carrier_invoice_headers
- carrier_invoice_items
- invoice_approval_logs
- oem_invoice_status_logs
- fssc_status_syncs

## 2.7 Integration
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

## 2.8 Reporting / Snapshot opsional
- daily_stock_snapshots
- yard_occupancy_snapshots
- dashboard_cache_metrics

---

# 3. ERD level tinggi

```text
USERS ---< USER_ROLES >--- ROLES ---< ROLE_PERMISSIONS >--- PERMISSIONS

SUPPLIERS ---< PART_SUPPLIER_MAPS >--- PARTS ---< INVENTORIES >--- WAREHOUSE_LOCATIONS
PARTS ---< PACKING_LIST_ITEMS >--- PACKING_LIST_HEADERS ---< KD_SHIPMENTS

RECEIPTS ---< RECEIPT_ITEMS >--- PARTS
RECEIPT_ITEMS ---< QC_INSPECTION_ITEMS >--- QC_INSPECTIONS
RECEIPT_ITEMS ---< PUTAWAY_ITEMS >--- PUTAWAYS
PARTS ---< INVENTORY_MOVEMENTS
WAREHOUSE_LOCATIONS ---< INVENTORY_MOVEMENTS >--- WAREHOUSE_LOCATIONS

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

# 4. ERD detail per domain

## 4.1 ERD WMS KD

```text
PART_CATEGORIES 1---* PARTS
UOMS 1---* PARTS
SUPPLIERS 1---* PART_SUPPLIER_MAPS *---1 PARTS
PACKAGING_TYPES 1---* PARTS

WAREHOUSES 1---* WAREHOUSE_AREAS
WAREHOUSE_AREAS 1---* WAREHOUSE_ZONES
WAREHOUSE_ZONES 1---* WAREHOUSE_LOCATIONS

KD_SHIPMENTS 1---* PACKING_LIST_HEADERS
PACKING_LIST_HEADERS 1---* PACKING_LIST_ITEMS
PACKING_LIST_ITEMS *---1 PARTS

RECEIPTS 1---* RECEIPT_ITEMS
RECEIPT_ITEMS *---1 PARTS
RECEIPT_ITEMS *---1 PACKING_LIST_ITEMS

QC_INSPECTIONS 1---* QC_INSPECTION_ITEMS
QC_INSPECTION_ITEMS *---1 RECEIPT_ITEMS

PUTAWAYS 1---* PUTAWAY_ITEMS
PUTAWAY_ITEMS *---1 RECEIPT_ITEMS
PUTAWAY_ITEMS *---1 WAREHOUSE_LOCATIONS

PARTS 1---* INVENTORIES
WAREHOUSE_LOCATIONS 1---* INVENTORIES
INVENTORY_STATUSES 1---* INVENTORIES

INVENTORIES 1---* INVENTORY_LOTS
INVENTORIES 1---* INVENTORY_MOVEMENTS

TRANSFERS 1---* TRANSFER_ITEMS
TRANSFER_ITEMS *---1 PARTS

STOCK_ADJUSTMENTS 1---* STOCK_ADJUSTMENT_ITEMS
CYCLE_COUNTS 1---* CYCLE_COUNT_ITEMS
STOCK_OPNAMES 1---* STOCK_OPNAME_ITEMS

KITTING_ORDERS 1---* KITTING_ORDER_ITEMS
PICKING_LISTS 1---* PICKING_LIST_ITEMS
ISSUE_HEADERS 1---* ISSUE_ITEMS
PRODUCTION_RETURNS 1---* PRODUCTION_RETURN_ITEMS
```

## 4.2 ERD Vehicle & Yard

```text
VEHICLE_MODELS 1---* VEHICLE_VARIANTS
VEHICLE_VARIANTS 1---* VEHICLES
VEHICLE_COLORS 1---* VEHICLES
VEHICLE_STATUSES 1---* VEHICLES

YARD_AREAS 1---* YARD_ZONES
YARD_ZONES 1---* YARD_SLOTS
YARD_RULES *---1 YARD_AREAS

VEHICLES 1---* VEHICLE_INBOUNDS
VEHICLES 1---* VEHICLE_POSITIONINGS
VEHICLES 1---* VEHICLE_MOVEMENTS
VEHICLES 1---* VEHICLE_STATUS_LOGS
VEHICLES 1---* VEHICLE_HOLD_LOGS
VEHICLES 1---* VEHICLE_PDIS
VEHICLES 1---* VEHICLE_DAMAGES
VEHICLES 1---* REPAIR_REQUESTS

INSPECTION_TEMPLATES 1---* INSPECTION_TEMPLATE_ITEMS
VEHICLE_PDIS 1---* VEHICLE_PDI_ITEMS

RFID_TAGS 1---* VIN_RFID_BINDINGS
VEHICLES 1---* VIN_RFID_BINDINGS
```

## 4.3 ERD Outbound, Supplier, Invoicing

```text
DEALERS 1---* OUTBOUND_ORDERS
CAR_CARRIERS 1---* OUTBOUND_ORDERS
OUTBOUND_REQUESTS 1---* OUTBOUND_ORDERS
OUTBOUND_ORDERS 1---* OUTBOUND_ORDER_ITEMS
OUTBOUND_ORDER_ITEMS *---1 VEHICLES

OUTBOUND_ORDERS 1---* DELIVERY_ORDERS
OUTBOUND_ORDERS 1---* ACTUAL_OUTBOUNDS
OUTBOUND_ORDERS 1---* BASTK_BATCHES
BASTK_BATCHES 1---* BASTK_ITEMS

CAR_CARRIERS 1---* SUPPLIER_DELIVERY_UPDATES
SUPPLIER_DELIVERY_UPDATES 1---* SUPPLIER_DELIVERY_PHOTOS

CAR_CARRIERS 1---* CARRIER_INVOICE_HEADERS
CARRIER_INVOICE_HEADERS 1---* CARRIER_INVOICE_ITEMS
CARRIER_INVOICE_ITEMS *---1 VEHICLES
```

---

# 5. Daftar tabel inti dan field penting

## 5.1 users
- id
- uuid
- name
- email
- password_digest / encrypted_password
- phone
- status
- user_type
- company_id
- plant_id
- active
- last_login_at
- created_at
- updated_at

## 5.2 roles
- id
- code
- name
- description

## 5.3 permissions
- id
- module_code
- action_code
- name

## 5.4 parts
- id
- uuid
- part_no
- part_name
- part_alias
- category_id
- uom_id
- packaging_type_id
- barcode
- qr_code
- lot_required
- serial_required
- shelf_life_days
- min_stock
- max_stock
- safety_stock
- active
- created_by
- updated_by

## 5.5 warehouses
- id
- code
- name
- warehouse_type
- is_internal
- is_external
- address
- active

## 5.6 warehouse_locations
- id
- warehouse_id
- area_id
- zone_id
- code
- rack_no
- row_no
- level_no
- bin_type
- capacity_qty
- capacity_volume
- active

## 5.7 packing_list_headers
- id
- shipment_id
- packing_list_no
- packing_date
- source_system
- import_status
- uploaded_by

## 5.8 packing_list_items
- id
- packing_list_header_id
- case_mark_no
- parent_case_mark_no
- part_id
- part_no
- qty
- uom
- packaging_level
- expected_location_code
- remarks

## 5.9 receipts
- id
- receipt_no
- warehouse_id
- receipt_type
- source_type
- source_ref_no
- supplier_id
- receipt_date
- status
- received_by

## 5.10 receipt_items
- id
- receipt_id
- packing_list_item_id
- part_id
- case_mark_no
- expected_qty
- received_qty
- damaged_qty
- shortage_qty
- qc_status_id
- inventory_status_id

## 5.11 qc_inspections
- id
- qc_no
- receipt_id
- inspection_date
- result
- inspector_id
- remarks

## 5.12 putaways
- id
- putaway_no
- warehouse_id
- putaway_date
- status
- performed_by

## 5.13 inventories
- id
- part_id
- warehouse_id
- area_id
- zone_id
- location_id
- case_mark_no
- lot_no
- serial_no
- inventory_status_id
- qty_on_hand
- qty_available
- qty_reserved
- qty_blocked
- qty_damaged
- received_at
- expiry_date

## 5.14 inventory_movements
- id
- movement_no
- movement_type
- reference_type
- reference_id
- part_id
- inventory_id
- source_warehouse_id
- source_location_id
- destination_warehouse_id
- destination_location_id
- case_mark_no
- lot_no
- qty
- movement_at
- performed_by
- remarks

## 5.15 stock_adjustments
- id
- adjustment_no
- warehouse_id
- adjustment_date
- reason_code_id
- status
- requested_by
- approved_by

## 5.16 cycle_counts
- id
- count_no
- warehouse_id
- scope_type
- scope_ref_id
- schedule_date
- count_date
- status
- created_by

## 5.17 stock_opnames
- id
- opname_no
- warehouse_id
- start_date
- end_date
- freeze_scope
- status
- variance_total
- created_by
- approved_by

## 5.18 kitting_orders
- id
- kitting_no
- request_no
- production_line_id
- schedule_date
- kitting_type
- status
- requested_by
- approved_by

## 5.19 issue_headers
- id
- issue_no
- issue_date
- production_line_id
- issue_type
- reference_no
- status
- issued_by

## 5.20 issue_items
- id
- issue_id
- part_id
- case_mark_no
- lot_no
- qty
- source_location_id
- destination_line_id

## 5.21 vehicles
- id
- uuid
- vin
- engine_no
- model_id
- variant_id
- color_id
- production_date
- source_line_id
- current_status_id
- current_yard_slot_id
- hold_flag
- washing_status
- pdi_status
- outbound_status
- active

## 5.22 rfid_tags
- id
- epc_code
- tag_code
- tag_type
- status
- activated_at
- deactivated_at

## 5.23 vin_rfid_bindings
- id
- vehicle_id
- rfid_tag_id
- bind_date
- bind_by
- active_flag

## 5.24 yard_slots
- id
- yard_area_id
- yard_zone_id
- slot_code
- row_no
- column_no
- slot_type
- capacity_unit
- occupied_unit
- active

## 5.25 vehicle_movements
- id
- movement_no
- vehicle_id
- source_slot_id
- destination_slot_id
- movement_reason
- moved_at
- moved_by
- remarks

## 5.26 vehicle_pdis
- id
- pdi_no
- vehicle_id
- template_id
- result
- washing_status
- checked_at
- checked_by
- remarks

## 5.27 vehicle_damages
- id
- damage_no
- vehicle_id
- damage_type_id
- location_on_vehicle
- severity
- photo_count
- status
- reported_at
- reported_by
- remarks

## 5.28 vehicle_hold_logs
- id
- vehicle_id
- hold_reason_id
- hold_status
- hold_at
- hold_by
- released_at
- released_by
- remarks

## 5.29 outbound_orders
- id
- outbound_no
- outbound_type
- request_source
- dealer_id
- carrier_id
- destination_id
- outbound_date
- status
- sales_order_no
- delivery_order_no
- created_by

## 5.30 outbound_order_items
- id
- outbound_order_id
- vehicle_id
- vin
- sequence_no
- pick_status
- load_status
- outbound_status

## 5.31 actual_outbounds
- id
- actual_outbound_no
- outbound_order_id
- actual_outbound_date
- carrier_id
- gate_no
- confirmed_by
- remarks

## 5.32 bastk_batches
- id
- bastk_batch_no
- outbound_order_id
- printed_at
- printed_by
- print_count

## 5.33 carrier_invoice_headers
- id
- invoice_no
- carrier_id
- invoice_date
- tax_base_amount
- vat_amount
- withholding_amount
- total_amount
- payment_status
- fssc_no
- status
- submitted_by

## 5.34 carrier_invoice_items
- id
- carrier_invoice_header_id
- vehicle_id
- outbound_order_id
- vin
- dealer_id
- shipping_fee
- remarks

## 5.35 integration_jobs
- id
- endpoint_id
- integration_type
- source_module
- payload_ref
- request_payload
- response_payload
- status
- retry_count
- next_retry_at
- created_at

---

# 6. Relasi yang wajib dijaga

## WMS KD
- `parts` → banyak `inventories`
- `warehouse_locations` → banyak `inventories`
- `receipts` → banyak `receipt_items`
- `receipt_items` → boleh lanjut ke `qc_inspection_items`
- `receipt_items` → boleh lanjut ke `putaway_items`
- `inventory_movements` harus selalu refer ke `part_id`
- `issue_items` harus mengurangi `inventories`

## Vehicle
- `vehicles.vin` wajib unik
- `vehicles.current_yard_slot_id` menunjuk slot saat ini
- `vehicle_movements` membentuk histori
- `vehicle_pdis`, `vehicle_damages`, `vehicle_hold_logs` semua mengarah ke `vehicle_id`
- `vin_rfid_bindings` hanya satu binding aktif per vehicle

## Supplier / Finance
- satu `carrier_invoice_header` punya banyak `carrier_invoice_items`
- tiap `carrier_invoice_item` bisa refer ke satu `vehicle_id`

---

# 7. Saran index database

## WMS
- `parts(part_no)`
- `parts(barcode)`
- `packing_list_items(case_mark_no)`
- `receipts(receipt_no)`
- `inventories(part_id, location_id, inventory_status_id)`
- `inventories(case_mark_no)`
- `inventories(lot_no)`
- `inventory_movements(movement_no)`
- `inventory_movements(part_id, movement_at)`

## Vehicle
- `vehicles(vin)` unique
- `rfid_tags(epc_code)` unique
- `vin_rfid_bindings(vehicle_id, active_flag)`
- `yard_slots(slot_code)` unique
- `vehicle_movements(vehicle_id, moved_at)`
- `outbound_orders(outbound_no)`
- `carrier_invoice_headers(invoice_no)`

---

# 8. Sidebar final aplikasi web

## Sidebar utama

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

# 9. Mockup dashboard utama

## 9.1 Executive Dashboard

```text
+----------------------------------------------------------------------------------+
| LOGO | Executive Dashboard                                      User | Plant ▼  |
+----------------------------------------------------------------------------------+
| [Total KD Stock] [Low Stock Alert] [Open Inbound] [Open Outbound] [Yard Occupy] |
|     1,245,330            85               12              7             82%      |
+----------------------------------------------------------------------------------+
| Warehouse Stock Trend                     | Yard Vehicle Status                   |
| ---------------------------------------- | ------------------------------------- |
| Chart                                    | Parked: 2,340                         |
|                                          | Hold: 45                              |
|                                          | PDI Pending: 78                       |
|                                          | Ready Outbound: 320                   |
+----------------------------------------------------------------------------------+
| Shortage Monitor                         | Integration Monitor                   |
| - Line A : 12 parts                      | DMS Queue : 3 failed                  |
| - Line B : 4 parts                       | SAP Queue : 1 retry                   |
| - Line C : 7 parts                       | RFID Reader Offline : 2              |
+----------------------------------------------------------------------------------+
| Today's Activities                                                           View |
| - 230 receipt items processed
| - 128 vehicles inbound
| - 75 vehicles outbound
| - 4 stock adjustments pending approval
+----------------------------------------------------------------------------------+
```

---

# 10. Mockup per menu — WMS KD

## 10.1 WMS KD > Master Data > Parts List

```text
+----------------------------------------------------------------------------------+
| Parts Master                                                        + Add Part   |
+----------------------------------------------------------------------------------+
| Search: [______________]  Category [▼]  Supplier [▼]  Status [▼]  Export [▼]    |
+----------------------------------------------------------------------------------+
| No | Part No     | Part Name           | UOM | Barcode     | Min | Max | Status |
| 1  | ENG-001     | Engine Assy         | PCS | 89990000001 | 10  | 100 | Active |
| 2  | DR-LF-002   | Door LH Front       | PCS | 89990000002 | 5   |  80 | Active |
| 3  | BUM-RR-010  | Rear Bumper         | PCS | 89990000003 | 4   |  50 | Active |
+----------------------------------------------------------------------------------+
| [View] [Edit] [Deactivate]                                                      |
+----------------------------------------------------------------------------------+
```

## 10.2 WMS KD > Master Data > Part Form

```text
+---------------------------------------------------------------+
| Add / Edit Part                                               |
+---------------------------------------------------------------+
| Part No            [____________________]                     |
| Part Name          [____________________]                     |
| Alias              [____________________]                     |
| Category           [▼__________________]                      |
| UOM                [▼__________________]                      |
| Packaging Type     [▼__________________]                      |
| Barcode            [____________________]                     |
| Lot Required       [ ] Yes                                    |
| Serial Required    [ ] Yes                                    |
| Shelf Life (days)  [________]                                 |
| Min Stock          [________]                                 |
| Max Stock          [________]                                 |
| Safety Stock       [________]                                 |
| Active             [x]                                        |
+---------------------------------------------------------------+
| [Save] [Save & New] [Cancel]                                 |
+---------------------------------------------------------------+
```

## 10.3 WMS KD > Shipment & Packing > Packing List Import

```text
+----------------------------------------------------------------------------------+
| Packing List Import                                               + Upload File  |
+----------------------------------------------------------------------------------+
| Shipment No [____________]  Source [TMS / Manual / API ▼]                         |
| Packing List No [________]  Packing Date [dd/mm/yyyy]                             |
+----------------------------------------------------------------------------------+
| Uploaded Files                                                                  |
| 1. PL_20260401_001.xlsx   Status: Parsed                                         |
| 2. PL_20260401_002.xlsx   Status: Waiting Validation                             |
+----------------------------------------------------------------------------------+
| Validation Result                                                                |
| Total Rows: 2,350                                                                |
| Valid: 2,320   Invalid: 30                                                       |
| Errors: Missing part no / duplicate case mark / unknown package                  |
+----------------------------------------------------------------------------------+
| [Validate] [Import] [Download Error Log]                                         |
+----------------------------------------------------------------------------------+
```

## 10.4 WMS KD > Inbound > Receiving

```text
+----------------------------------------------------------------------------------+
| Receiving                                                           + New Receipt |
+----------------------------------------------------------------------------------+
| Receipt No: RCV/INT/202604/0001                                                   |
| Warehouse: [Internal WH ▼]  Supplier: [ABC Supplier ▼]  Date: [04/04/2026]       |
| Source Ref: [Packing List / Shipment / Manual ▼]                                  |
+----------------------------------------------------------------------------------+
| Scan Area                                                                         |
| Case Mark: [___________________________] [Scan]                                   |
| Part Barcode: [________________________] [Scan]                                   |
| Qty Received: [________]                                                          |
+----------------------------------------------------------------------------------+
| Line Items                                                                        |
| No | Case Mark | Part No | Part Name | Expected | Received | Damaged | QC Status |
| 1  | CM000123  | ENG-001 | Engine    | 10       | 10       | 0       | Pending   |
+----------------------------------------------------------------------------------+
| [Save Draft] [Submit Receiving] [Print Label]                                    |
+----------------------------------------------------------------------------------+
```

## 10.5 WMS KD > Inbound > QC Check

```text
+----------------------------------------------------------------------------------+
| QC Check                                                           Pending: 32    |
+----------------------------------------------------------------------------------+
| Receipt No [____________]  Warehouse [▼]  Date [▼]                               |
+----------------------------------------------------------------------------------+
| Receipt Item Detail                                                               |
| Case Mark     : CM000123                                                          |
| Part          : ENG-001 - Engine Assy                                             |
| Received Qty  : 10                                                                |
| Damaged Qty   : 1                                                                 |
+----------------------------------------------------------------------------------+
| QC Result                                                                         |
| [ ] Pass   [ ] Partial   [ ] Reject                                               |
| Accepted Qty [____]   Rejected Qty [____]                                         |
| Notes [______________________________________________________________]            |
+----------------------------------------------------------------------------------+
| [Submit QC] [Cancel]                                                              |
+----------------------------------------------------------------------------------+
```

## 10.6 WMS KD > Inbound > Putaway

```text
+----------------------------------------------------------------------------------+
| Putaway Execution                                                   Ready: 24     |
+----------------------------------------------------------------------------------+
| Putaway No: PTW/202604/0007                                                        |
| Suggested Location: WH-A / ZONE-01 / BIN-A01-01                                   |
+----------------------------------------------------------------------------------+
| Scan Case Mark [____________________] [Scan]                                      |
| Scan Destination Bin [________________] [Scan]                                    |
| Qty [________]                                                                     |
+----------------------------------------------------------------------------------+
| Item Summary                                                                       |
| Part      : ENG-001 - Engine Assy                                                  |
| Case Mark : CM000123                                                               |
| Available : 10                                                                     |
+----------------------------------------------------------------------------------+
| [Confirm Putaway] [Skip]                                                          |
+----------------------------------------------------------------------------------+
```

## 10.7 WMS KD > Inventory > Stock Overview

```text
+----------------------------------------------------------------------------------+
| Stock Overview                                                      Export ▼      |
+----------------------------------------------------------------------------------+
| Search [____________] Warehouse [▼] Location [▼] Status [▼] Lot [▼]              |
+----------------------------------------------------------------------------------+
| Part No | Part Name   | Warehouse | Location    | Case Mark | Lot  | Avail | Hold|
| ENG-001 | Engine      | INT-WH    | BIN-A01-01  | CM000123  | L001 | 10    | 0   |
| DR-001  | Door LH     | EXT-WH    | BIN-B03-02  | CM000555  | L010 | 50    | 2   |
+----------------------------------------------------------------------------------+
| [View Detail] [Move] [Adjust] [Block]                                             |
+----------------------------------------------------------------------------------+
```

## 10.8 WMS KD > Inventory > Stock Movement

```text
+----------------------------------------------------------------------------------+
| Stock Movement History                                             Export ▼       |
+----------------------------------------------------------------------------------+
| Movement No [________] Part [________] Date From [____] To [____] Type [▼]       |
+----------------------------------------------------------------------------------+
| No | Date       | Move No        | Part     | Type     | Source    | Dest     |Qty|
| 1  | 04/04/2026 | MOV/24040001   | ENG-001  | PUTAWAY  | TRANSIT   | A01-01   |10 |
| 2  | 04/04/2026 | MOV/24040002   | ENG-001  | ISSUE    | A01-01    | LINE-01  | 2 |
+----------------------------------------------------------------------------------+
| [View] [Print]                                                                    |
+----------------------------------------------------------------------------------+
```

## 10.9 WMS KD > Inventory Control > Cycle Count

```text
+----------------------------------------------------------------------------------+
| Cycle Count                                                         + New Count   |
+----------------------------------------------------------------------------------+
| Count No [________] Warehouse [▼] Scope [Location / Part / Zone ▼] Status [▼]   |
+----------------------------------------------------------------------------------+
| Count Sheet                                                                         |
| No | Location   | Part     | System Qty | Count Qty | Variance | Status          |
| 1  | BIN-A01-01 | ENG-001  | 10         | 10        | 0        | Match           |
| 2  | BIN-A01-02 | DR-001   | 20         | 18        | -2       | Need Approval   |
+----------------------------------------------------------------------------------+
| [Submit Count] [Request Approval]                                                 |
+----------------------------------------------------------------------------------+
```

## 10.10 WMS KD > Inventory Control > Stock Opname

```text
+----------------------------------------------------------------------------------+
| Stock Opname                                                        + New Opname  |
+----------------------------------------------------------------------------------+
| Opname No [________] Warehouse [▼] Start [____] End [____] Status [▼]            |
+----------------------------------------------------------------------------------+
| Freeze Scope: [All Warehouse / Zone / Location / Part ▼]                          |
| Recount Required If Variance > [___]                                              |
+----------------------------------------------------------------------------------+
| Summary                                                                           |
| Total Items: 5,240                                                                |
| Counted: 5,010                                                                    |
| Variance Items: 88                                                                |
| Total Variance Value: Rp __________                                               |
+----------------------------------------------------------------------------------+
| [Freeze Stock] [Generate Sheet] [Post Adjustment]                                 |
+----------------------------------------------------------------------------------+
```

## 10.11 WMS KD > Production Supply > Kitting Order

```text
+----------------------------------------------------------------------------------+
| Kitting Orders                                                      + New Kitting |
+----------------------------------------------------------------------------------+
| Kitting No [________] Prod Line [▼] Schedule Date [____] Status [▼]              |
+----------------------------------------------------------------------------------+
| No | Part No | Part Name | Required Qty | Picked Qty | Shortage Qty | Status     |
| 1  | ENG-001 | Engine    | 10           | 10         | 0            | Complete   |
| 2  | DR-001  | Door LH   | 20           | 18         | 2            | Partial    |
+----------------------------------------------------------------------------------+
| [Generate Picking] [Execute Kitting] [Issue to Production]                        |
+----------------------------------------------------------------------------------+
```

## 10.12 WMS KD > Production Supply > Issue to Production

```text
+----------------------------------------------------------------------------------+
| Issue to Production                                                 + New Issue   |
+----------------------------------------------------------------------------------+
| Issue No [________] Prod Line [▼] Issue Date [____] Reference [Kitting ▼]        |
+----------------------------------------------------------------------------------+
| Scan Bin [____________]  Scan Part [____________]  Qty [____]                     |
+----------------------------------------------------------------------------------+
| Issue Detail                                                                       |
| No | Part No | Part Name | Lot | Source Bin | Qty | Destination Line             |
| 1  | ENG-001 | Engine    | L01 | A01-01     | 2   | Line 1                       |
+----------------------------------------------------------------------------------+
| [Post Issue] [Save Draft]                                                         |
+----------------------------------------------------------------------------------+
```

---

# 11. Mockup per menu — Vehicle & Yard

## 11.1 Vehicle & Yard > Master > Vehicle Models

```text
+----------------------------------------------------------------------------------+
| Vehicle Models                                                       + Add Model  |
+----------------------------------------------------------------------------------+
| Search [____________] Status [▼]                                                   |
+----------------------------------------------------------------------------------+
| Code     | Model Name     | Brand  | Body Type | Active                           |
| TIGGO8   | Tiggo 8 Pro    | Chery  | SUV       | Yes                              |
| OMODA5   | Omoda 5        | Chery  | SUV       | Yes                              |
+----------------------------------------------------------------------------------+
| [View] [Edit]                                                                      |
+----------------------------------------------------------------------------------+
```

## 11.2 Vehicle & Yard > Vehicle Inbound > Import VIN from Hyvision

```text
+----------------------------------------------------------------------------------+
| Import VIN from Hyvision                                            Sync Now      |
+----------------------------------------------------------------------------------+
| Batch No [__________] Date [____] Status [▼]                                     |
+----------------------------------------------------------------------------------+
| No | VIN               | Model   | Variant  | Color  | Prod Date  | Import Status|
| 1  | LVVDB21B0...001   | OMODA5  | RZ       | White  | 04/04/2026 | Success      |
| 2  | LVVDB21B0...002   | OMODA5  | RZ       | Black  | 04/04/2026 | Success      |
+----------------------------------------------------------------------------------+
| [Re-Sync Failed] [Download Error Log]                                             |
+----------------------------------------------------------------------------------+
```

## 11.3 Vehicle & Yard > Vehicle Inbound > VIN Verification + RFID Binding

```text
+----------------------------------------------------------------------------------+
| VIN Verification & RFID Binding                                      Queue: 18    |
+----------------------------------------------------------------------------------+
| Scan VIN Barcode [___________________________] [Scan]                             |
| Scan RFID Tag   [___________________________] [Scan]                              |
+----------------------------------------------------------------------------------+
| Vehicle Detail                                                                     |
| VIN      : LVVDB21B0...001                                                         |
| Model    : OMODA5                                                                  |
| Variant  : RZ                                                                      |
| Color    : White                                                                   |
| Status   : Imported                                                                |
+----------------------------------------------------------------------------------+
| Binding Result                                                                     |
| RFID EPC : E20034120123456789012345                                                |
| Binding  : Ready                                                                   |
+----------------------------------------------------------------------------------+
| [Bind RFID] [Skip]                                                                 |
+----------------------------------------------------------------------------------+
```

## 11.4 Vehicle & Yard > Yard Operations > Yard Layout

```text
+----------------------------------------------------------------------------------+
| Yard Layout Map                                                    Area: Handal ▼ |
+----------------------------------------------------------------------------------+
| Filters: Zone [▼] Status [▼] Model [▼] Search VIN [____________]                 |
+----------------------------------------------------------------------------------+
| Zone A                                                                            |
| [A01][A02][A03][A04][A05][A06][A07][A08]                                          |
| [A09][A10][A11][A12][A13][A14][A15][A16]                                          |
| Legend: [Green=Available] [Blue=Occupied] [Red=Hold] [Yellow=PDI]                |
+----------------------------------------------------------------------------------+
| Selected Slot: A12                                                                 |
| VIN: LVVDB21B0...001                                                               |
| Model: OMODA5                                                                      |
| Status: Parked                                                                     |
| [View Vehicle] [Move Here] [Reserve Slot]                                         |
+----------------------------------------------------------------------------------+
```

## 11.5 Vehicle & Yard > Yard Operations > Move Vehicle

```text
+----------------------------------------------------------------------------------+
| Move Vehicle                                                         + Quick Move |
+----------------------------------------------------------------------------------+
| Scan VIN [________________________] [Scan]                                        |
| Source Slot [AUTO] A12                                                            |
| Destination Slot [________________] [Scan]                                        |
| Reason [Relocation / PDI / Loading / Repair ▼]                                    |
+----------------------------------------------------------------------------------+
| Vehicle Summary                                                                    |
| VIN      : LVVDB21B0...001                                                         |
| Model    : OMODA5                                                                  |
| Status   : Parked                                                                  |
+----------------------------------------------------------------------------------+
| [Confirm Move] [Cancel]                                                            |
+----------------------------------------------------------------------------------+
```

## 11.6 Vehicle & Yard > Inspection > PDI

```text
+----------------------------------------------------------------------------------+
| PDI Inspection                                                      Queue: 56      |
+----------------------------------------------------------------------------------+
| VIN [________________] [Scan]   Template [PDI Standard ▼]                         |
+----------------------------------------------------------------------------------+
| Checklist                                                                          |
| [x] Exterior Body OK                                                               |
| [x] Tire Pressure OK                                                               |
| [ ] Accessories Complete                                                           |
| [x] Battery OK                                                                     |
| [ ] No Damage                                                                      |
+----------------------------------------------------------------------------------+
| Washing Status [Pending / Done ▼]                                                  |
| Result         [Pass / Fail / Partial ▼]                                           |
| Notes          [__________________________________________________________]        |
+----------------------------------------------------------------------------------+
| [Save PDI] [Hold Vehicle] [Create Damage Record]                                  |
+----------------------------------------------------------------------------------+
```

## 11.7 Vehicle & Yard > Inspection > Damage Record

```text
+----------------------------------------------------------------------------------+
| Vehicle Damage Record                                                + Add Damage |
+----------------------------------------------------------------------------------+
| VIN [________________] [Scan]                                                        |
| Damage Type [Scratch / Dent / Broken ▼]                                             |
| Location on Vehicle [Front Bumper ▼]                                                |
| Severity [Minor / Major / Critical ▼]                                               |
| Upload Photo [Choose Files]                                                         |
| Notes [____________________________________________________________]                |
+----------------------------------------------------------------------------------+
| [Submit Damage] [Save Draft]                                                        |
+----------------------------------------------------------------------------------+
```

## 11.8 Vehicle & Yard > Outbound > Outbound Order

```text
+----------------------------------------------------------------------------------+
| Outbound Orders                                                      + New Order   |
+----------------------------------------------------------------------------------+
| Outbound Type [Sales Order / Media / Manual ▼]                                    |
| Dealer [▼]  Carrier [▼]  Destination [▼]  Date [____]                             |
| Sales Order No [__________________]                                                |
+----------------------------------------------------------------------------------+
| VIN Selection                                                                       |
| Search VIN [_____________]                                                         |
| No | VIN               | Model   | Color  | Status | Slot | Select               |
| 1  | LVVDB21B0...001   | OMODA5  | White  | Ready  | A12  | [x]                  |
| 2  | LVVDB21B0...002   | OMODA5  | Black  | Ready  | A13  | [x]                  |
+----------------------------------------------------------------------------------+
| [Generate Delivery Order] [Submit Outbound]                                       |
+----------------------------------------------------------------------------------+
```

## 11.9 Vehicle & Yard > Outbound > Actual Outbound

```text
+----------------------------------------------------------------------------------+
| Actual Outbound                                                      Queue: 8      |
+----------------------------------------------------------------------------------+
| Outbound No [____________] Carrier [▼] Gate [▼] Date [____]                       |
| Scan VIN [________________________] [Scan]                                        |
+----------------------------------------------------------------------------------+
| Selected VINs                                                                       |
| No | VIN               | Model   | Load Status | PDI | Washing | Result          |
| 1  | LVVDB21B0...001   | OMODA5  | Loaded      | OK  | Done    | Ready           |
+----------------------------------------------------------------------------------+
| [Confirm Actual Outbound] [Print BASTK]                                           |
+----------------------------------------------------------------------------------+
```

---

# 12. Mockup per menu — Supplier Portal

## 12.1 Supplier Portal > Delivery Tracking

```text
+----------------------------------------------------------------------------------+
| Supplier Delivery Tracking                                          User: Carrier |
+----------------------------------------------------------------------------------+
| Delivery No [____________] Status [▼] Date [____]                                |
+----------------------------------------------------------------------------------+
| Delivery Detail                                                                    |
| Dealer        : ABC Dealer                                                        |
| Vehicle Count : 5                                                                 |
| Carrier       : PT XYZ                                                            |
+----------------------------------------------------------------------------------+
| Update Form                                                                        |
| Pick-up Date    [____]                                                            |
| Receiving Date  [____]                                                            |
| Upload Unit Photo [Choose Files]                                                  |
| Upload BASTK     [Choose Files]                                                   |
| Upload Accessory [Choose Files]                                                   |
| Status           [On Delivery / Received / Completed ▼]                           |
+----------------------------------------------------------------------------------+
| [Save Update] [Final Submit]                                                      |
+----------------------------------------------------------------------------------+
```

## 12.2 Supplier Portal > Invoice Submission

```text
+----------------------------------------------------------------------------------+
| Carrier Invoice Submission                                          + New Invoice |
+----------------------------------------------------------------------------------+
| Invoice No [______________]   Invoice Date [____]                                  |
| Carrier    [AUTO] PT XYZ                                                           |
+----------------------------------------------------------------------------------+
| Selected VINs                                                                       |
| No | VIN               | Dealer       | Shipping Fee | Select                      |
| 1  | LVVDB21B0...001   | ABC Dealer   | [_________]  | [x]                         |
| 2  | LVVDB21B0...002   | XYZ Dealer   | [_________]  | [x]                         |
+----------------------------------------------------------------------------------+
| Tax Calculation                                                                     |
| VAT % [11]   Withholding % [2]                                                     |
| Base Amount  : Rp __________                                                       |
| VAT Amount   : Rp __________                                                       |
| WHT Amount   : Rp __________                                                       |
| Total Amount : Rp __________                                                       |
+----------------------------------------------------------------------------------+
| Upload Scanned Invoice [Choose File]                                               |
| [Submit Invoice]                                                                    |
+----------------------------------------------------------------------------------+
```

---

# 13. Mockup per menu — Reports

## 13.1 Report list screen

```text
+----------------------------------------------------------------------------------+
| Reports Center                                                       Export ▼     |
+----------------------------------------------------------------------------------+
| Report Type [▼] Date From [____] To [____] Warehouse [▼] Yard [▼]                |
+----------------------------------------------------------------------------------+
| Available Reports                                                                   |
| - Receiving Report                                                                  |
| - Putaway Report                                                                    |
| - Stock by Location                                                                  |
| - Stock Movement Report                                                              |
| - Stock Aging                                                                        |
| - Cycle Count Variance                                                               |
| - Vehicle Inbound Report                                                             |
| - Yard Occupancy Report                                                              |
| - Vehicle Aging                                                                      |
| - Outbound History per VIN                                                           |
| - Carrier Invoice Status                                                             |
+----------------------------------------------------------------------------------+
| [Generate Report] [Save as Favorite]                                               |
+----------------------------------------------------------------------------------+
```

---

# 14. Mockup mobile app

## 14.1 Mobile app utama — role selector

```text
+------------------------------+
|      CHERY OPS MOBILE        |
+------------------------------+
| [1] Warehouse Handheld       |
| [2] Yard Handheld            |
| [3] PDI Tablet               |
| [4] Supplier Portal          |
+------------------------------+
| User: operator01             |
| [Logout]                     |
+------------------------------+
```

---

# 15. Mobile mockup — Warehouse Handheld

## 15.1 Dashboard

```text
+------------------------------+
| Warehouse Handheld           |
+------------------------------+
| Open Receipts       12       |
| Putaway Pending      8       |
| Unpacking Pending   15       |
| Quick Stock Lookup          |
+------------------------------+
| [Receive]                   |
| [Putaway]                   |
| [Unpack]                    |
| [Transfer]                  |
| [Stock Lookup]              |
+------------------------------+
```

## 15.2 Receive screen

```text
+------------------------------+
| Receiving                    |
+------------------------------+
| Scan Case Mark               |
| [______________] [Scan]      |
| Scan Part                    |
| [______________] [Scan]      |
| Qty                          |
| [______]                     |
+------------------------------+
| [Save Line]                  |
| [Submit Receipt]             |
+------------------------------+
```

## 15.3 Putaway screen

```text
+------------------------------+
| Putaway                      |
+------------------------------+
| Case Mark : CM000123         |
| Suggested : BIN-A01-01       |
| Scan Bin                     |
| [______________] [Scan]      |
| Qty [____]                   |
+------------------------------+
| [Confirm Putaway]            |
+------------------------------+
```

## 15.4 Unpacking screen

```text
+------------------------------+
| Unpacking                    |
+------------------------------+
| Scan Case Mark               |
| [____________] [Scan]        |
| Scan Part                    |
| [____________] [Scan]        |
| Qty                          |
| [____]                       |
| Cripple? [ ]                 |
+------------------------------+
| [Save]                       |
| [Submit]                     |
+------------------------------+
```

---

# 16. Mobile mockup — Yard Handheld

## 16.1 Dashboard

```text
+------------------------------+
| Yard Handheld                |
+------------------------------+
| Inbound Queue      18        |
| PDI Queue          56        |
| Ready Outbound      7        |
+------------------------------+
| [VIN Verify]                |
| [RFID Bind]                 |
| [Assign Slot]               |
| [Move Vehicle]              |
| [Stock Take]                |
| [Actual Outbound]           |
+------------------------------+
```

## 16.2 VIN verify & bind

```text
+------------------------------+
| VIN Verify + RFID Bind       |
+------------------------------+
| Scan VIN                     |
| [______________] [Scan]      |
| Scan RFID                    |
| [______________] [Scan]      |
+------------------------------+
| VIN : LVV...001              |
| Model : OMODA5               |
+------------------------------+
| [Bind]                       |
+------------------------------+
```

## 16.3 Assign slot

```text
+------------------------------+
| Assign Yard Slot             |
+------------------------------+
| VIN : LVV...001              |
| Suggested Slot : A12         |
| Scan Slot                    |
| [____________] [Scan]        |
+------------------------------+
| [Confirm Slot]               |
+------------------------------+
```

## 16.4 Move vehicle

```text
+------------------------------+
| Move Vehicle                 |
+------------------------------+
| Scan VIN                     |
| [____________] [Scan]        |
| Source : A12                 |
| Scan Target Slot             |
| [____________] [Scan]        |
| Reason [▼]                   |
+------------------------------+
| [Confirm Move]               |
+------------------------------+
```

## 16.5 Actual outbound

```text
+------------------------------+
| Actual Outbound              |
+------------------------------+
| Outbound No                  |
| [____________]               |
| Scan VIN                     |
| [____________] [Scan]        |
+------------------------------+
| Carrier : PT XYZ             |
| Gate : Gate 2                |
+------------------------------+
| [Confirm Outbound]           |
+------------------------------+
```

---

# 17. Mobile mockup — PDI Tablet

## 17.1 PDI queue

```text
+----------------------------------+
| PDI Queue                        |
+----------------------------------+
| 1. LVV...001   OMODA5   White    |
| 2. LVV...002   OMODA5   Black    |
| 3. LVV...003   TIGGO8   Grey     |
+----------------------------------+
| [Open Selected]                  |
+----------------------------------+
```

## 17.2 PDI form

```text
+----------------------------------+
| PDI Inspection                   |
+----------------------------------+
| VIN : LVV...001                  |
| Model : OMODA5                   |
+----------------------------------+
| [x] Exterior OK                  |
| [x] Tire OK                      |
| [ ] Accessories Complete         |
| [x] Interior OK                  |
| [ ] No Damage                    |
+----------------------------------+
| Result [Pass / Fail ▼]           |
| Notes [____________________]     |
| [Take Photo]                     |
+----------------------------------+
| [Save PDI] [Create Damage]       |
+----------------------------------+
```

---

# 18. Mobile mockup — Supplier Portal

## 18.1 Delivery update

```text
+------------------------------+
| Supplier Delivery Update     |
+------------------------------+
| Delivery No                  |
| [____________]               |
| Pick-up Date [____]          |
| Receiving Date [____]        |
| Upload Unit Photo            |
| [Choose File]                |
| Upload BASTK                 |
| [Choose File]                |
+------------------------------+
| [Save Update]                |
| [Final Submit]               |
+------------------------------+
```

## 18.2 Invoice screen

```text
+------------------------------+
| Carrier Invoice              |
+------------------------------+
| Invoice No [________]        |
| VIN Count : 5                |
| Base Amt  : Rp ______        |
| VAT       : Rp ______        |
| WHT       : Rp ______        |
| Total     : Rp ______        |
| Upload Invoice [File]        |
+------------------------------+
| [Submit Invoice]             |
+------------------------------+
```

---

# 19. Saran sequence build mockup per fase

## Phase A — Master & Setup
- Part Master
- Warehouse Master
- Location Master
- Vehicle Model
- Yard Area / Slot
- User & Role

## Phase B — Core Transaksi WMS
- Packing List Import
- Receiving
- QC
- Putaway
- Stock Overview
- Stock Movement
- Transfer
- Adjustment

## Phase C — Inventory Control & Production
- Cycle Count
- Stock Opname
- Kitting
- Issue
- Return
- Shortage

## Phase D — Core Vehicle
- VIN Import
- RFID Bind
- Positioning
- Movement
- Yard Layout
- PDI
- Damage

## Phase E — Outbound & Supplier
- Outbound Order
- Actual Outbound
- BASTK
- Supplier Delivery Update
- Invoice Submission

## Phase F — Admin & Integration
- Integration Monitor
- Retry Center
- API Logs
- Approval Matrix
- Audit Trail

---

# 20. Penutup

Dokumen ini sudah cukup kuat sebagai dasar lanjut karena sudah mencakup:
- struktur database inti
- ERD high-level
- relasi utama
- menu sidebar
- mockup master
- mockup transaksi
- mockup laporan
- mockup mobile

Langkah berikutnya yang paling tepat adalah:
1. lengkapi data dictionary field per table
2. buat ERD final tabel lengkap
3. buat spesifikasi form per menu
4. buat flow aksi per halaman
5. buat prompt AI builder

