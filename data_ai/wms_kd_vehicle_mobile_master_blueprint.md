# Blueprint Utuh Aplikasi WMS KD + Vehicle Management + Yard + Mobile App

## 1. Tujuan Dokumen
Dokumen ini menjadi dasar utuh untuk merancang, membangun, dan mengimplementasikan aplikasi **WMS KD + Vehicle Management + Yard Management** yang dapat dipakai sebagai acuan analisa, desain, pengembangan web app, mobile app, dan integrasi enterprise. Dokumen ini menggabungkan dua hal:
1. **Core system** yang wajib ada agar aplikasi benar-benar berfungsi sebagai WMS dan Vehicle Management yang matang.
2. **Scope of Work (SoW) customer** yang menambahkan flow operasional spesifik, aktor, proses scan, RFID, supplier tracking, invoicing, dan integrasi ke sistem lain.

## 2. Prinsip Desain Final
Struktur aplikasi ideal dibagi menjadi 5 lapisan:
1. **Core WMS KD**  
   Mesin utama warehouse untuk parts: receiving, putaway, inventory, stock movement, transfer, adjustment, cycle count, stock opname, kitting, issue, return, traceability.
2. **Core Vehicle & Yard**  
   Mesin utama vehicle logistics: vehicle registry, vehicle inbound, yard positioning, movement, status, PDI, hold/release, outbound, gate out, history.
3. **SoW Process Layer**  
   Penyesuaian flow customer: internal/external warehouse, unloading area, case mark scanning, unpacking, cripple product, VIN import, RFID binding, temporary VDC, outbound type, supplier tracking, invoicing.
4. **Integration Layer**  
   DMS, SAP, TMS, FSSC, ERP/WMS internal, RFID middleware, Hyvision/production feed.
5. **Mobile / Handheld Layer**  
   Warehouse handheld, yard handheld, supplier mobile portal, tablet inspection/PDI.

## 3. Scope Final Aplikasi
Aplikasi ideal diposisikan sebagai:

**Automotive WMS KD + Vehicle & Yard Management Platform**  
dengan:
- supplier portal
- invoicing
- RFID integration
- barcode scanning
- mobile handheld app
- dashboard, reports, audit, approval, notification
- integrasi ke sistem enterprise

Ini berarti aplikasi bukan hanya gudang biasa, bukan hanya yard tracking, dan bukan hanya flow scanner.

## 4. Core WMS KD yang Wajib Ada

### 4.1 Master Data WMS
- Part Master
- Part Category
- UOM
- Supplier
- Packaging / Case Mark Type
- Warehouse
- Warehouse Area
- Zone
- Rack / Bin / Storage Location
- Inventory Status
- QC Status
- Reason Code
- Production Line
- Buffer Area
- Unpacking Area
- Transit Area
- External Warehouse Master
- Internal Warehouse Master

### 4.2 Inbound WMS
- Packing List Import
- ASN / Shipment Reference
- Shipment Info
- Receiving
- Unloading Internal
- Unloading External
- Transit Receiving
- QC Check
- Putaway
- Unpacking
- Exception Handling

### 4.3 Inventory Core
- Stock Overview
- Stock by Part
- Stock by Case Mark
- Stock by Lot / Batch
- Stock by Warehouse
- Stock by Zone
- Stock by Location
- Stock by Status
- Available / Reserved / Blocked / QC / Damaged Stock
- Aging Stock

### 4.4 Inventory Transaction Engine
- Inventory Movement
- Transfer Location
- Transfer Warehouse
- Repacking / Unpacking
- Adjustment
- Block / Unblock
- Scrapping
- Damaged / Cripple Product Handling
- Movement History

### 4.5 Inventory Control
- Cycle Count
- Stock Opname
- Recount
- Variance Approval
- Reconciliation
- Audit Log

### 4.6 Production Supply
- Kitting Order
- Kitting Execution
- Picking List
- Line Feeding
- Buffer Transfer
- Issue to Production
- Production Return
- Shortage Monitor
- Part Traceability

### 4.7 Kenapa Core WMS Tetap Wajib
Walaupun SoW customer banyak menekankan flow scanner, unloading, dan inbound/outbound operasional, modul inventory, movement, stock opname, adjustment, cycle count, transfer, issue, return, dan traceability tetap wajib. Tanpa ini, aplikasi hanya menjadi flow input, bukan WMS yang matang.

## 5. Core Vehicle & Yard yang Wajib Ada

### 5.1 Master Data Vehicle
- Vehicle Model
- Vehicle Variant
- Color
- VIN Rule
- Vehicle Status
- Hold Reason
- Damage Type
- Inspection Template
- PDI Checklist
- Yard Area
- Yard Zone
- Yard Slot
- Yard Rule
- Dealer
- Destination
- Car Carrier / Towing Vendor
- Vessel / Shipment Info

### 5.2 Vehicle Inbound
- VIN Import from Production / Hyvision
- Vehicle Handover
- VIN Verification
- RFID VIN Binding
- RFID Tag Registration
- Temporary Yard / Temporary VDC Inbound
- Transfer to Yard / Warehouse / Other VDC
- Yard Allocation by Rule Engine
- Vehicle Status Update
- Location Update

### 5.3 Yard Operations
- Yard Positioning
- Yard Transfer
- Vehicle Movement
- Vehicle Search
- Slot Occupancy
- Real-Time Vehicle Location
- Yard Availability Monitoring
- Yard Stock View
- Vehicle Aging

### 5.4 Inspection & Quality
- PDI
- Damage Inspection
- Repair Request
- Repair Completion
- Hold
- Release Hold
- Re-inspection
- Washing Status
- PDI Status Update

### 5.5 Outbound / Dispatch
- Outbound Request
- Sales Order Outbound
- Media / Event Outbound
- Manual Outbound
- VIN Picking
- Carrier Selection
- Delivery Order
- Actual Outbound
- Gate Out
- BASTK Print
- Vehicle History per VIN

### 5.6 Yard Stock Taking & Maintenance
- RFID Handheld Stock Taking
- Physical vs System Compare
- Yard Reconciliation
- VIN Aging Monitor
- Yard Maintenance Schedule
- Maintenance Activity Log

## 6. SoW Process Layer yang Menempel di Atas Core

### 6.1 KD Flow Extension
- KD Shipment Info
- Import Packing List
- Internal / External WH decision
- KD arrive internal WH
- KD arrive external WH
- Unloading Area INT
- Unloading Area EXT
- Scan Casemark & Storage Barcode
- Transfer Storage
- Urgent Production Consume decision
- Store to Unloading Storage
- Store to Chery Area Storage
- Store to Handal Area Storage
- Move to Unpacking Area
- Scan Casemark + Part + Qty
- Go to Buffer Production Area
- Part Consume for Production
- Quality Test
- Pass QC / Re-Inspection / NG Product

### 6.2 Vehicle Flow Extension
- Vehicle Handover
- Import VIN Data from Hyvision
- Upload VIN to SAP
- RFID VIN Binding
- Vehicle PDI & RFID Tag Install
- Temporary VDC at Handal
- Temporary VDC Full decision
- Store to Handal VDC
- Generate Row No. and Storage
- Select VDC Area + Scan VIN
- Transfer Vehicle
- Inbound Vehicle
- Get Outbound Request from DMS
- Outbound Type
- Sales Order Outbound
- Generate Delivery Order
- Picking / PDI / etc
- Actual Outbound
- Print BASTK
- Carrier Confirm
- Carrier Invoice Submit
- Billing
- Receive Invoice & Approval
- Paid System Status
- Complete Invoice Status

### 6.3 Cara Memahami SoW terhadap Core
Flow SoW bukan pengganti core. Flow SoW adalah **business scenario operasional customer**, sedangkan core adalah **mesin aplikasi**. Jadi desain ideal harus selalu berbentuk:
**Core + SoW + Integration + Mobile**.

## 7. Modul Integrasi yang Harus Ada

### 7.1 Production / Hyvision Integration
Fungsi:
- import VIN
- import model / variant / color
- import production completion event
- import vehicle handover
- optional import production order / requirement

### 7.2 DMS Integration
Fungsi:
- receive sales order VIN outbound
- dealer data sync
- delivery order sync
- outbound confirmation pushback

### 7.3 SAP Integration
Fungsi:
- upload VIN to SAP
- send SO / GI status
- send billing-related status
- optional master sync

### 7.4 TMS Integration
Fungsi:
- KD shipment info
- carrier / shipment status
- car carrier logistics reference

### 7.5 FSSC Integration
Fungsi:
- supplier invoice status
- FSSC number
- processed / paid / completed status
- status log

### 7.6 RFID Middleware Integration
Fungsi:
- fixed reader event
- handheld RFID event
- tag registration
- tag lifecycle
- gate read event
- yard zone read event
- missed read reconciliation

## 8. Supporting Modules

### 8.1 User, Role, Access
- user management
- role management
- permission matrix
- warehouse access
- yard access
- supplier login
- external staff login

### 8.2 Approval & Workflow
- stock adjustment approval
- recount approval
- hold release approval
- invoice approval
- status override approval

### 8.3 Audit Trail
- transaction log
- field change log
- integration log
- API request / response log
- RFID read log
- supplier activity log

### 8.4 Document & Attachment
- upload packing list
- upload photo unit
- upload BASTK
- upload accessories photo
- upload scanned invoice
- upload damage photo
- upload supporting docs

### 8.5 Notification
- inbound pending
- stock shortage
- VDC full alert
- PDI pending
- hold aging
- outbound pending
- invoice pending approval
- integration error alert

### 8.6 Dashboard & Reports
- warehouse dashboard
- vehicle dashboard
- yard dashboard
- supplier dashboard
- finance dashboard
- integration monitor

## 9. Mobile App yang Ideal

### 9.1 Web App
Untuk:
- admin
- supervisor
- planner
- inventory controller
- yard manager
- finance
- IT / integration monitoring

### 9.2 Handheld Mobile App - Warehouse
Untuk internal/external warehouse staff:
- login
- scan case mark
- scan storage barcode
- receiving
- unloading
- transit inbound
- putaway
- transfer
- unpacking
- scan part + qty
- cripple product
- quick stock lookup
- buffer transfer
- issue / return

### 9.3 Handheld Mobile App - Yard / VDC
Untuk PDI & VDC staff:
- scan VIN
- VIN verify
- RFID bind
- assign yard slot
- move vehicle
- inbound vehicle
- transfer vehicle
- PDI checklist
- washing update
- damage report
- hold / release request
- stock taking by RFID
- actual outbound scan
- print / reprint basic document trigger

### 9.4 Mobile Supplier Portal
Untuk car carrier / towing:
- login
- select delivery number
- pickup date input
- receiving date input
- upload photo unit
- upload BASTK photo
- upload accessories photo
- submit progress
- invoice submission
- invoice status tracking

### 9.5 Tablet App - Inspection
Untuk inspector:
- PDI checklist
- damage marking
- photo capture
- repair action
- re-inspection
- pass/fail

## 10. Menu Final Aplikasi

### 10.1 Web Menu - WMS KD
- Dashboard
- Master Data
- Shipment & Packing
- Inbound
- Inventory
- Inventory Control
- Production Supply
- Reports

Detail:
- Parts, Packaging/Casemark, Suppliers, Warehouses, Areas/Zones, Locations, Inventory Status, QC Status, Production Lines, Reason Codes
- KD Shipment Info, Packing List Import, ASN/References, Shipment History
- Receiving, Unloading Internal, Unloading External, Transit Area, QC Check, Putaway, Unpacking, Exception Handling
- Stock Overview, Stock by Location, Stock by Casemark, Stock by Lot, Stock Movement, Transfer Location, Transfer Warehouse, Adjustment, Block/Unblock, Aging
- Cycle Count, Stock Opname, Reconciliation, Variance Approval
- Kitting Order, Picking, Buffer Transfer, Issue to Production, Production Return, Cripple Product, Shortage Monitor, Part Traceability

### 10.2 Web Menu - Vehicle & Yard
- Dashboard
- Master Data
- Vehicle Inbound
- Yard Operations
- Inspection
- Outbound
- Supplier Portal
- Reports

Detail:
- Models, Variants, Colors, Vehicle Status, Hold Reasons, Damage Types, PDI Templates, Dealers, Car Carriers, Yard Areas, Yard Zones, Yard Slots, Yard Rules
- Import VIN from Hyvision, Vehicle Handover, VIN Verification, RFID Binding, Temporary VDC, Inbound Vehicle, Vehicle History
- Positioning, Transfer Vehicle, Move Vehicle, Yard Availability, Vehicle Search, Yard Stock, Aging Monitor, Maintenance Schedule
- PDI, Washing Update, Damage Inspection, Repair Request, Re-Inspection, Hold/Release
- Outbound Request, Outbound Type, Sales Order Outbound, Media/Event Outbound, Manual Outbound, VIN Picking, Carrier Selection, Delivery Order, Actual Outbound, Gate Out, BASTK Printing
- Delivery Tracking, Photo Updates, Carrier Confirmation, Invoice Submission, Invoice Status

### 10.3 Web Menu - Integration & Admin
- Integration Monitor
- DMS Queue
- SAP Queue
- TMS Queue
- FSSC Queue
- RFID Events
- API Logs
- Retry Center
- Reconciliation
- Users
- Roles
- Approval Matrix
- Numbering Rules
- Notifications
- Audit Trail

## 11. Data Model Inti

### 11.1 Common
- users
- roles
- permissions
- user_role_maps
- approval_flows
- approval_logs
- audit_logs
- attachments
- notifications
- number_sequences
- integration_endpoints
- integration_logs
- api_request_logs
- retry_queues

### 11.2 WMS Master
- parts
- part_categories
- uoms
- suppliers
- packaging_types
- case_marks
- warehouses
- warehouse_areas
- warehouse_zones
- warehouse_locations
- inventory_statuses
- qc_statuses
- production_lines
- reason_codes

### 11.3 WMS Transaction
- kd_shipments
- packing_list_headers
- packing_list_items
- asn_headers
- asn_items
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

### 11.4 Vehicle Master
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

### 11.5 Vehicle Transaction
- vehicles
- vehicle_imports
- vehicle_handovers
- vin_rfid_bindings
- rfid_tags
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

### 11.6 Supplier & Finance
- supplier_delivery_updates
- supplier_delivery_photos
- carrier_confirmations
- carrier_invoice_headers
- carrier_invoice_items
- invoice_approval_logs
- oem_invoice_status_logs
- fssc_status_syncs

### 11.7 Integration
- hyvision_import_jobs
- dms_orders
- sap_sync_jobs
- tms_shipments
- fssc_status_jobs
- rfid_reader_events
- rfid_handheld_events
- rfid_tag_lifecycle_logs

## 12. Business Rules Inti

### 12.1 WMS KD
- case mark harus valid terhadap packing list
- location harus aktif
- part qty saat unpacking harus tervalidasi
- mismatch harus masuk exception
- cripple product harus tercatat terpisah
- blocked stock tidak bisa issue
- adjustment wajib approval
- stock opname variance wajib approval
- movement harus menyimpan source dan destination
- traceability part harus bisa ditelusuri per shipment, case mark, location, dan movement

### 12.2 Vehicle & Yard
- VIN harus unik
- RFID tag satu aktif per VIN
- slot tidak boleh double occupied jika capacity 1
- temporary VDC capacity harus terkontrol
- hold vehicle tidak boleh outbound
- PDI fail harus masuk hold / repair / re-inspection
- actual outbound harus update vehicle status dan outbound date
- outbound history harus lengkap per VIN

### 12.3 Supplier & Finance
- supplier hanya melihat delivery miliknya
- final submit mengunci data update
- invoice dapat memilih banyak VIN
- tax dihitung otomatis
- status invoice harus terdokumentasi sampai paid / completed

## 13. Arsitektur Teknis yang Ideal

### Backend
- Ruby 3.4.x
- Rails 8 atau Rails 7
- MySQL / MariaDB
- Redis
- Sidekiq

### Auth & Access
- Devise
- CanCanCan
- acts_as_tenant bila multi-company / multi-plant

### Web UI
- Bootstrap 5
- jQuery
- DataTables
- Select2
- Daterangepicker

### Mobile App
**Opsi A - PWA / Web Mobile**
- cepat dibangun
- maintenance ringan
- cocok untuk scanner via browser / webview

**Opsi B - Flutter Mobile App**
- cocok untuk offline queue
- camera / RFID / scanner integration lebih kuat
- supplier portal dan inspection lebih nyaman

### Integration
- REST API JSON
- webhook receiver
- background queue
- retry mechanism
- reconciliation report

## 14. Desain Mobile App per Peran

### Warehouse Handheld
Halaman:
- login
- dashboard sederhana
- scan case mark
- scan storage barcode
- receiving
- putaway
- transfer
- unpacking
- input qty
- cripple product
- quick inventory check

### Yard Handheld
Halaman:
- login
- scan VIN
- bind RFID
- assign slot
- move vehicle
- vehicle lookup
- stock take
- actual outbound
- scan gate out

### PDI Tablet
Halaman:
- vehicle queue
- PDI checklist
- washing status
- damage record
- photo capture
- hold / release request
- re-inspection result

### Supplier Mobile
Halaman:
- delivery list
- delivery detail
- pickup date
- receiving date
- upload photo unit
- upload BASTK
- upload accessories
- invoice submit
- invoice tracking

## 15. Tahapan Implementasi Ideal

### Phase 1 - Core WMS KD
- master data
- packing list
- receiving
- unloading
- putaway
- unpacking
- inventory
- movement
- transfer
- adjustment
- cripple product

### Phase 2 - Inventory Control & Production Supply
- cycle count
- stock opname
- kitting
- issue
- return
- shortage
- traceability

### Phase 3 - Core Vehicle & Yard
- VIN import
- VIN verify
- RFID bind
- yard positioning
- movement
- search
- yard availability
- aging

### Phase 4 - Inspection & Outbound
- PDI
- damage
- hold / release
- outbound request
- carrier selection
- actual outbound
- BASTK
- gate out

### Phase 5 - Supplier & Invoicing
- supplier portal
- delivery updates
- photo uploads
- invoice submission
- payment tracking
- FSSC status

### Phase 6 - Full Integration
- DMS
- SAP
- TMS
- FSSC
- RFID middleware
- reconciliation dashboard

## 16. Dokumen dan Master yang Wajib Dibuat

### 16.1 Business Documents
- BRD
- SRS
- SoW final internal
- BPMN / process flow
- user role matrix
- approval matrix
- integration matrix
- exception matrix
- cutover plan
- UAT scenario

### 16.2 Data & Master Templates
- part master template
- packaging / case mark template
- warehouse / area / bin template
- inventory opening balance template
- vehicle model / variant / color template
- yard area / zone / slot template
- dealer template
- carrier template
- damage type template
- PDI checklist template
- supplier user template

### 16.3 SOP / Manual
- SOP receiving
- SOP putaway
- SOP unpacking
- SOP stock transfer
- SOP stock opname
- SOP issue to production
- SOP vehicle inbound
- SOP RFID binding
- SOP yard movement
- SOP PDI
- SOP actual outbound
- SOP supplier update
- SOP invoice submission
- admin manual
- integration support manual

## 17. Kesimpulan Final
Aplikasi yang ideal harus dibangun ulang dengan format:
1. **Core WMS KD lengkap**
2. **Core Vehicle & Yard lengkap**
3. **SoW customer sebagai business process extension**
4. **Integration layer yang rapi dan terpisah**
5. **Mobile / handheld app sebagai bagian resmi solusi**

Pendekatan inilah yang paling aman untuk dipakai sebagai dasar generate via AI, karena:
- tidak kehilangan fondasi WMS
- tidak kehilangan fondasi Vehicle/Yard
- tetap match dengan flow customer
- siap dipakai langsung
- siap dikembangkan bertahap ke integrasi enterprise

## 18. Rekomendasi Penggunaan Dokumen Ini
Dokumen ini paling tepat dipakai untuk:
- dasar analisa bisnis
- dasar module breakdown
- dasar ERD dan data dictionary
- dasar UI/UX web dan mobile
- dasar prompt AI Builder
- dasar diskusi dengan customer, developer, dan tim implementasi

## 19. Lanjutan yang Disarankan
Setelah dokumen ini, paket paling ideal untuk dibuat adalah:
1. ERD lengkap
2. Data dictionary per table
3. Screen list dan field list per menu
4. Mockup web dan mobile
5. Prompt AI Builder super lengkap untuk Rails + mobile app