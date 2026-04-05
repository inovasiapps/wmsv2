# Menu CRUD Build Checklist

Tanggal audit: 2026-04-04
Sumber acuan:
- `data_ai/wms_vehicle_integrated_master_blueprint.md`
- `data_ai/wms_kd_vehicle_design_erd_mockup.md`
- `data_ai/wms_kd_vehicle_full_specification.md`
- `db/seeds.rb`
- `config/routes.rb`

## Ringkasan

Status saat ini:
- Master data: mayoritas sudah punya CRUD aktif
- Transaksi inti: mayoritas sudah punya CRUD aktif
- Transaksi lanjutan: masih ada gap
- Laporan: hampir seluruhnya belum dibuat
- Integration & Admin operasional: masih belum dibuat

## Sudah Aktif

### Master Data
- Part Categories
- UOMs
- Suppliers
- Packaging Types
- Parts
- Part Supplier Maps
- Warehouses
- Warehouse Areas
- Warehouse Zones
- Storage Locations
- Inventory Statuses
- QC Statuses
- Production Lines
- Reason Codes
- Vehicle Models
- Vehicle Variants
- Vehicle Colors
- Vehicle Statuses
- Hold Reasons
- Damage Types
- Inspection Templates
- Inspection Template Items
- Dealers
- Car Carriers
- Towing Companies
- Destinations
- RFID Tags
- Yard Areas
- Yards
- Yard Zones
- Yard Slots
- Yard Rules

### WMS KD Transactions
- Packing List Import
- Receiving
- QC Check
- Putaway

### WMS KD Listing / Operational Screen
- Stock Overview
- Stock Movement

### Vehicle & Yard Transactions
- Import VIN from Hyvision
- VIN Verification & RFID Binding
- Vehicle Handover
- Assign Yard Slot
- Move Vehicle
- Vehicle Positioning
- Yard Stock Take
- PDI Inspection
- Damage Record
- Hold Vehicle
- Repair Request
- Outbound Requests
- Outbound Orders
- Delivery Orders
- Actual Outbound
- Gate Out
- BASTK

### Supplier Portal Transactions
- Delivery Tracking
- Invoice Submission
- Invoice Status
- FSSC Sync Status

### Administration
- Users
- Roles & Permissions
- Navigation Management

## Sudah Ada Halaman, Tapi Belum CRUD Penuh

Area ini sudah punya layar aktif, tapi belum dibentuk sebagai CRUD transaksi penuh:
- Stock Overview
- Stock Movement

## Belum Dibuat Sama Sekali

### Phase 1: Transaksi Operasional Tinggi

#### WMS KD
- Shipment Intake
- Packing List Validation
- Unpacking
- Transfer
- Stock Adjustment
- Shortage Monitor
- Traceability
- Cycle Count
- Stock Opname
- Stock Take Variance
- Kitting Orders
- Picking Lists
- Issue to Production
- Production Returns

#### Supplier Portal
- Delivery Photos
- Carrier Confirmations

### Phase 2: Visual / Special Screen

#### Vehicle & Yard
- Yard Layout

Catatan:
- `Yard Layout` lebih cocok dibuat sebagai layar visual operasional, bukan CRUD generik.

### Phase 3: Integration & Admin Operasional

#### Integration Monitor
- Integration Endpoints
- Integration Jobs
- Integration Logs

#### Queue / Retry Center
- Retry Queues
- Failed Jobs

#### RFID Events
- RFID Reader Events
- RFID Handheld Events
- RFID Tag Lifecycle

#### API Logs
- API Request Logs
- Middleware Logs

#### Admin Support
- Approval Matrix
- Numbering Rules
- Audit Trail

## Laporan Belum Dibuat

### WMS KD Reports
- Reports Center
- Receiving Report
- Putaway Report
- Stock by Location
- Stock Movement Report
- Stock Aging
- Cycle Count Variance

### Vehicle & Yard Reports
- Reports Center
- Vehicle Inbound Report
- Yard Occupancy Report
- Vehicle Aging Report
- Outbound History per VIN

## Prioritas Build Yang Disarankan

### Priority A
- Shipment Intake
- Packing List Validation
- Unpacking
- Transfer
- Stock Adjustment
- Cycle Count
- Stock Opname

Alasan:
- Menutup alur WMS KD end-to-end dari inbound ke inventory control.

### Priority B
- Kitting Orders
- Picking Lists
- Issue to Production
- Production Returns
- Shortage Monitor
- Traceability

Alasan:
- Menutup alur production supply dan traceability.

### Priority C
- Delivery Photos
- Carrier Confirmations
- Yard Layout

Alasan:
- Menyempurnakan supplier proof dan layar operasional yard.

### Priority D
- Integration Endpoints
- Integration Jobs
- Integration Logs
- Retry Queues
- RFID Reader Events
- RFID Handheld Events
- RFID Tag Lifecycle
- API Request Logs
- Middleware Logs
- Approval Matrix
- Numbering Rules
- Audit Trail

Alasan:
- Penting untuk enterprise readiness, tapi bukan blocker operasional harian awal.

### Priority E
- Semua reports

Alasan:
- Laporan paling aman dibangun setelah transaksi utama stabil.

## Urutan Kerja Praktis

1. Selesaikan WMS KD transaction gap
2. Selesaikan production supply
3. Selesaikan supplier proof screen
4. Bangun yard visual screen
5. Bangun integration/admin operational screen
6. Tutup dengan reporting module
