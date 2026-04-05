# Master Blueprint
## WMS KD + Vehicle Management + Yard + Supplier Tracking + Invoicing + System Integration
### Chery Automotive Logistics Platform - Integrated Foundation Document

**Version:** 1.0  
**Prepared For:** Application design, architecture, implementation, and AI-assisted project generation  
**Positioning:** End-to-end operational platform for KD parts, finished vehicles, yard, supplier tracking, invoicing, and enterprise integration

---

## 1. Purpose of This Document

This document consolidates:
- the earlier WMS KD and Vehicle Management blueprint,
- the customer flow and Scope of Work,
- the required operational details,
- the integration scope,
- the application structure from business flow to technical implementation.

The goal is to provide **one complete and unified foundation document** so the system can be designed, generated, developed, and implemented from start to finish without relying on fragmented chat history.

This blueprint is intentionally written as a **build-ready reference** for:
- business analysts,
- solution architects,
- UI/UX designers,
- Ruby on Rails developers,
- QA teams,
- implementation consultants,
- AI builders / code generation tools.

---

## 2. Executive Summary

The customer requirement is not only a standard warehouse application.  
The requested solution is an **integrated automotive logistics operations platform** with the following major domains:

1. **WMS KD**
   - Manage KD parts from packing list import to unloading, storage, unpacking, production feeding, and traceability.

2. **Vehicle Management**
   - Manage VIN-based finished vehicles from production handover to PDI, RFID registration, yard allocation, movement, outbound, and status tracking.

3. **Yard Management**
   - Manage temporary VDC, permanent VDC, area rules, yard slotting, occupancy, stock-taking, aging, and vehicle visibility.

4. **Supplier Tracking**
   - Provide operational collaboration with car carrier / towing vendors for pick-up, receiving, document/photo upload, and delivery status.

5. **Invoicing**
   - Support carrier invoice submission, invoice status, payment progress, and FSSC status flow.

6. **System Integration**
   - Integrate with DMS, SAP, Hyvision/production feed, TMS, FSSC, and RFID middleware/hardware.

Therefore, the final application should be positioned as:

> **Automotive KD Parts Warehouse and Finished Vehicle Yard Management Platform**

This is broader than a classic WMS and broader than a simple yard application.

---

## 3. Final Scope Positioning

### 3.1 Core Scope
- KD Parts WMS
- Vehicle Management
- Yard Management
- Barcode Operations
- RFID Operations
- Real-time status and traceability
- Dashboards and reports
- Audit trails and role-based access

### 3.2 Extended Operational Scope
- External warehouse operations
- Temporary VDC / Handal area flow
- Sales order outbound flow
- Media/event/manual outbound flow
- Carrier tracking portal
- Carrier invoice submission
- Invoice approval and payment status

### 3.3 Integration Scope
- Hyvision / production vehicle data import
- SAP outbound / SO / GI related integration points
- DMS sales order VIN request
- TMS shipment / KD shipment info
- FSSC invoice status
- RFID middleware / fixed reader / handheld device integration

---

## 4. Business Objectives

The system must solve the following business needs:

### 4.1 KD Parts Objectives
- Eliminate manual KD parts movement tracking
- Improve inbound and outbound control
- Enable case mark scanning and storage validation
- Improve unpacking quantity accuracy
- Reduce missing, mismatch, and damaged-case errors
- Support internal and external warehouse operations
- Improve production supply visibility
- Build end-to-end part traceability

### 4.2 Vehicle Objectives
- Eliminate manual Excel-based yard tracking
- Track vehicle unit by VIN in real time
- Support RFID and barcode verification
- Improve temporary VDC and yard control
- Support PDI and status update flows
- Improve outbound accuracy and history

### 4.3 Supplier and Finance Objectives
- Track car carrier / towing progress per delivery
- Capture evidence photos and milestone dates
- Support invoice submission and payment visibility
- Create operational visibility across logistics and finance

### 4.4 Technology Objectives
- Mobile-friendly handheld usage
- Hardware integration readiness
- High availability and scalability
- Clean API integration and retry/reconciliation logic
- Production-grade operational auditability

---

## 5. Final Process Landscape

### 5.1 End-to-End High-Level Process

```text
KD Shipment Info / Packing List
        ↓
Import Packing List
        ↓
Master Data Setup / Warehouse Context
        ↓
KD Arrive Internal WH or External WH
        ↓
Unloading / Transit / Storage Scan
        ↓
Move to Internal Storage / Chery / Handal / Unpacking
        ↓
Scan Case Mark + Part + Quantity Validation
        ↓
Buffer Production Area
        ↓
Part Consumption for Production
        ↓
Quality / Exception Handling
        ↓
Finished Vehicle Created
        ↓
Vehicle Handover from Production / Hyvision
        ↓
VIN Verification + RFID Binding
        ↓
PDI / Temporary VDC / Yard Allocation
        ↓
Movement / Storage / Aging / Visibility
        ↓
Outbound Request from DMS / Manual / Event
        ↓
Picking / PDI / Carrier Assignment
        ↓
Actual Outbound / BASTK / Delivery Tracking
        ↓
Invoice Submission / Approval / Payment Status
```

---

## 6. Final Solution Modules

### 6.1 Module Group A - Core Platform
- Authentication and authorization
- User, role, and profile management
- Organization / plant / location management
- Audit trail
- Notification engine
- Attachment and file management
- Numbering and configuration
- Dashboard framework
- Master import utility

### 6.2 Module Group B - WMS KD
- Packing list import
- KD part master
- Packaging / case mark master
- Warehouse and storage management
- Internal warehouse operations
- External warehouse operations
- Unloading and transit processes
- Storage transfer
- Unpacking and quantity validation
- Production supply and consumption support
- Cripple / damaged product management
- KD traceability and status monitoring

### 6.3 Module Group C - Vehicle Management
- Vehicle data import from production/Hyvision
- VIN verification
- Vehicle handover
- RFID-VIN binding
- PDI flow
- Temporary VDC handling
- Vehicle storage and allocation
- Yard movement and slotting
- Vehicle aging and maintenance record
- Vehicle status history

### 6.4 Module Group D - Yard Management
- Yard area master
- Yard rule engine
- Yard capacity monitoring
- Yard stock-taking
- Vehicle search and real-time location
- Yard occupancy dashboard
- RFID reader and zone event support

### 6.5 Module Group E - Outbound Management
- Outbound request intake from DMS
- Outbound type classification
- Sales order outbound
- Event/media outbound
- Manual outbound
- Delivery order generation
- Picking and pre-dispatch
- PDI and washing status updates
- Actual outbound processing
- BASTK printing
- Carrier assignment

### 6.6 Module Group F - Supplier Portal
- Supplier login
- Delivery selection
- Pick-up and receiving date update
- Photo upload: unit, BASTK, accessories
- Progress update workflow
- Final submission and lock mechanism

### 6.7 Module Group G - Invoicing
- Carrier invoice submission
- Multi-VIN invoice support
- Dealer auto display
- Shipping fee entry
- VAT / withholding tax calculation
- Invoice document upload
- Invoice status flow
- OEM/subsidiary invoice status update
- FSSC number update
- Payment completion visibility

### 6.8 Module Group H - Integration
- DMS connector
- SAP connector
- Hyvision / production connector
- TMS connector
- FSSC connector
- RFID middleware connector
- Retry, reconciliation, and error queue

---

## 7. Final Application Menu Structure

## 7.1 Dashboard
- Executive Dashboard
- Operations Dashboard
- WMS KD Dashboard
- Vehicle Dashboard
- Yard Dashboard
- Supplier Tracking Dashboard
- Invoice Dashboard
- Integration Dashboard
- Exception Dashboard

## 7.2 Master Data
### Organization & Common
- Plants
- Warehouses
- External Warehouses
- Unloading Areas
- Buffer Areas
- Production Areas
- Handal / VDC Areas
- Users
- Roles
- Dealers
- Carriers / Towing Companies
- Ship / Vessel Information
- Reason Codes
- Status Codes
- Number Sequences

### KD Master
- KD Parts
- Part Categories
- UOM
- Packaging Types
- Case Mark Rules
- Storage Barcodes
- Internal Storage Locations
- External Storage Locations
- Transit Locations
- Chery Area Storage
- Handal Area Storage

### Vehicle Master
- Vehicle Models
- Vehicle Variants
- Colors
- VIN Source Mapping
- Vehicle Status
- PDI Checklist Master
- Damage Types
- Maintenance Types
- Yard Areas
- Yard Zones
- Yard Rows
- Yard Slots
- Yard Rules

### Finance / Supplier Master
- Supplier Portals
- Invoice Types
- Tax Rules
- Billing Rules
- FSSC Status Mapping

## 7.3 WMS KD Operations
- Import Packing List
- Master Data Setup Check
- Internal / External Warehouse Decision
- KD Arrival Registration
- Unloading Area INT
- Unloading Area EXT
- Scan Case Mark & Storage Barcode
- Transfer Storage
- Move to External Warehouse
- Store to Unloading Storage
- Store to Chery Area Storage
- Store to Handal Area Storage
- Move to Unpacking Area
- Unpacking KD Part
- Scan Part & Input Quantity
- Buffer Production Area
- Part Consume for Production
- Cripple Product Recording
- KD Traceability
- KD Status Monitor
- KD Exception Center

## 7.4 Vehicle Operations
- Vehicle Handover
- Import VIN Data from Hyvision
- Upload VIN to SAP
- RFID VIN Binding
- Vehicle PDI & RFID Tag Install
- Temporary VDC at Handal
- Temporary VDC Full Decision
- Store to Handal VDC
- Transfer Vehicle
- Generate Row No and Storage
- Select VDC Area / Scan VIN
- Inbound Vehicle
- Vehicle Search
- VIN Tracking
- Vehicle Status Update
- Vehicle Aging Monitor
- Vehicle Maintenance Record

## 7.5 Outbound Operations
- Get Outbound Request from DMS
- Outbound Type
- Select Other Outbound
- Sales Order Outbound
- Generate Delivery Order
- Picking / PDI / Etc
- Actual Outbound
- Print BASTK
- Actual Carrier Confirmation
- Car Carrier Confirm
- Car Carrier Invoice Submit

## 7.6 Dealer / SSM / Finance / CSI
- Dealer PO
- Approve by SSM Team
- Allocate VIN
- Approve SO
- Vehicle Shipping and GI
- Billing
- Receive Invoice & Approval
- Paid System Status
- Complete Invoice Status

## 7.7 Reports & Analytics
- KD Inbound Report
- KD Outbound Report
- Storage Utilization
- Case Mark Movement History
- Part Consumption Report
- Cripple Product Report
- Vehicle Inbound Report
- Yard Stock Report
- Yard Utilization
- Vehicle Aging Report
- RFID Event Report
- Outbound History by VIN
- Carrier Performance
- Supplier Tracking Progress
- Invoice Status Report
- Integration Log Report
- Exception and Retry Report

## 7.8 Administration & Integration
- API Monitor
- Retry Queue
- Sync Logs
- Reconciliation
- Device Registration
- RFID Reader Setup
- Handheld Setup
- SAP Mapping
- DMS Mapping
- FSSC Mapping
- TMS Mapping
- Interface Error Handling
- Audit Logs

---

## 8. User Roles and Actors

### 8.1 Internal Roles
- Super Admin
- Project Admin
- Master Data Admin
- WMS KD Staff
- Warehouse Supervisor
- External Warehouse Staff
- Production Coordinator
- Vehicle Handover Staff
- PDI Staff
- VDC Staff
- Yard Supervisor
- Sales Admin
- SSM Team
- Finance Staff
- CSI Staff
- Integration Admin
- Auditor / Viewer

### 8.2 External Roles
- Car Carrier Vendor
- Towing Vendor
- Supplier Portal User
- Dealer Portal Viewer (optional)
- Read-only integration service accounts

### 8.3 Role Design Principle
Each role must be governed by:
- plant-level access
- warehouse-level access
- yard-area-level access
- action permissions
- approval permissions
- document upload rights
- integration monitor rights

---

## 9. Detailed Functional Blueprint - WMS KD

### 9.1 Import Packing List
Purpose:
- Import KD shipment packing list periodically.

Required fields:
- packing_list_no
- shipment_no
- case_mark_no
- part_no
- part_name
- parent_part_no
- child_part_no
- quantity
- package_type
- source
- expected_warehouse
- ETA/arrival reference

Key rules:
- duplicate packing list prevention
- mandatory mapping to master part
- parent-child relationship validation
- import log and exception report

### 9.2 Master Data Setup
Purpose:
- Ensure all referenced master data exists before operation.

System checks:
- part master ready
- packaging ready
- storage barcode ready
- warehouse setup ready
- user access ready

### 9.3 Internal / External Warehouse Decision
Purpose:
- Decide whether incoming KD shipment goes to internal warehouse or external warehouse.

Decision factors:
- capacity
- urgency for production
- storage policy
- customer-defined rules

### 9.4 KD Arrival Registration
Purpose:
- Register arrival to internal or external WH.

Data:
- shipment reference
- arrival datetime
- warehouse type
- transporter
- operator
- remarks

### 9.5 Unloading Area Operations
Support two distinct operational lanes:
- Unloading Area INT
- Unloading Area EXT

Required actions:
- scan case mark
- validate against packing list
- validate unloading area
- update current step status

### 9.6 Scan Case Mark and Storage Barcode
Purpose:
- Confirm exact storage movement and traceability.

Rules:
- case mark must exist
- storage barcode must be valid and active
- operator must belong to allowed area
- every scan writes a timestamped movement event

### 9.7 Transfer Storage
Purpose:
- Move KD cases between storage points.

Examples:
- external transit to external storage
- external storage to internal unloading
- internal unloading to Chery area
- internal unloading to Handal area
- any allowed route defined by process map

### 9.8 Urgent Production Consume Decision
Decision logic:
- If urgent production need exists, route faster to consumption or unpacking path.
- If not urgent, store first.

This requires:
- production request visibility
- priority tagging
- exception monitoring

### 9.9 Store to Unloading Storage / Chery Area / Handal Area
Required:
- location validation
- warehouse/area mapping
- case mark update
- occupancy and capacity validation

### 9.10 Move to Unpacking Area
Purpose:
- Move KD parts to unpacking area prior to quantity validation and production preparation.

Rules:
- only valid case marks can be unpacked
- movement history must remain intact
- area transfer approval optional by configuration

### 9.11 Unpacking KD Part
Purpose:
- Break case/package into actual parts for production usage.

Required operations:
- scan case mark
- scan part
- input actual quantity
- compare expected vs actual
- record discrepancy
- support partial unpacking if business allows

### 9.12 Scan Part and Input Quantity
This is a critical control point.
System must:
- validate part against case mark relationship
- validate entered quantity
- record operator and time
- create exception if over or under quantity

### 9.13 Go to Buffer Production Area
Purpose:
- Move unpacked parts to staging/buffer before production consumption.

### 9.14 Part Consume for Production
Purpose:
- Register material movement from warehouse/buffer to production use.

Needed support:
- production order reference if available
- line reference
- quantity issued
- consumption timestamp
- traceability to future VIN if available

### 9.15 Quality Test / Pass QC / Re-Inspection / NG Product
Customer flow indicates:
- quality test
- pass QC decision
- re-inspection if failed
- record NG product
- upload BIN / location / cripple description

Therefore the application must include:
- QC inspection record
- QC result
- re-inspection loop
- NG / cripple product register
- evidence fields
- reason code and corrective action

### 9.16 KD Traceability
Must answer:
- Where is this case mark now?
- What storage history did it have?
- What quantity was unpacked?
- What discrepancy occurred?
- Was it consumed for production?
- Which operator handled it?
- Was there any NG or cripple issue?

---

## 10. Detailed Functional Blueprint - Vehicle Management

### 10.1 Vehicle Handover
Purpose:
- Handover finished vehicle from production into yard/VDC flow.

Input:
- VIN
- model
- variant
- color
- production datetime
- handover source
- condition

### 10.2 Import VIN Data from Hyvision
Purpose:
- Import production data into WMS Vehicle domain.

Fields:
- VIN
- engine number if available
- model
- variant
- color
- production date
- source line
- optional trim/spec details

Rules:
- VIN must be unique
- import must be logged
- reprocessing and duplicate handling needed

### 10.3 Upload VIN to SAP
Purpose:
- Send or sync VIN to SAP as required by operational flow.

This requires:
- interface queue
- request/response log
- error/retry handling
- acknowledgment tracking

### 10.4 RFID VIN Binding
Purpose:
- Link physical RFID tag to vehicle VIN.

Required:
- tag serial
- bind datetime
- operator
- current zone
- tag status lifecycle

### 10.5 Vehicle PDI and RFID Tag Install
Purpose:
- Complete PDI check and tag installation flow.

System must support:
- checklist execution
- pass/fail
- notes
- photo evidence if needed
- link to RFID installation status

### 10.6 Temporary VDC at Handal
Purpose:
- Manage temporary storage flow if direct allocation is not possible.

Need:
- temporary VDC status
- occupancy control
- capacity monitoring
- transfer rules to final yard area

### 10.7 Temporary VDC Full Decision
Purpose:
- Decide what happens when temporary VDC is full.

Flow implication:
- store to Handal VDC
- transfer elsewhere
- delay until availability
- route by yard rule

### 10.8 Generate Row Number and Storage
Purpose:
- System-assisted storage suggestion for yard placement.

This requires:
- yard rule engine
- area availability
- model/variant priority
- row/slot generation logic

### 10.9 Select VDC Area and Scan VIN
Operator flow:
- choose target area
- scan VIN
- confirm storage

### 10.10 Inbound Vehicle
Purpose:
- Register vehicle into selected yard area.

System updates:
- current area
- current slot/row
- status
- storage timestamp

### 10.11 Vehicle Search and VIN Tracking
Search by:
- VIN
- model
- variant
- area
- row
- slot
- RFID tag
- status
- aging bracket

### 10.12 Vehicle Aging and Maintenance Recording
Purpose:
- Monitor units staying too long and record maintenance while in yard.

Maintenance examples:
- battery check
- cleaning
- periodic engine start
- cosmetic inspection
- temporary preservation

### 10.13 Status Monitoring
Minimum statuses:
- production_handover
- vin_imported
- sap_uploaded
- rfid_bound
- pdi_in_progress
- pdi_passed
- temporary_vdc
- stored
- selected_for_outbound
- dispatched
- invoice_in_progress
- completed

---

## 11. Detailed Functional Blueprint - Outbound

### 11.1 Get Outbound Request from DMS
Purpose:
- Accept DMS sales order and VIN outbound request.

Need:
- API intake
- VIN list
- dealer data
- request type
- sync log
- retry support

### 11.2 Outbound Type
Supported types:
- sales order
- media/event/marketing
- manual outbound

Each type should drive different business rules.

### 11.3 Select Other Outbound
Manual operational handling for non-standard cases:
- demo unit
- event support
- internal transfer
- repair dispatch
- urgent management request

### 11.4 Sales Order Outbound
Main flow:
- DMS order received
- dealer identified
- VIN allocated
- sales order validated
- outbound proceeds

### 11.5 Generate Delivery Order
System must generate operational DO with:
- dealer
- carrier
- scheduled date
- selected VINs
- destination
- loading instruction

### 11.6 Picking, PDI, Etc
This step implies a pre-outbound operational checkpoint.
The application should support:
- pick vehicle from yard
- move to staging area
- pre-dispatch PDI confirmation
- washing status update
- document readiness

### 11.7 Actual Outbound
Purpose:
- Confirm physical vehicle departure.

Needed:
- VIN scan
- carrier confirmation
- outbound datetime
- editable carrier override if needed
- final location exit
- history log

### 11.8 Print BASTK
Support:
- batch printing
- delivery details
- dealer details
- VIN list
- signatures / e-sign optional in later phase

### 11.9 Car Carrier Confirm
Need confirmation from carrier side or internal user with carrier reference.

### 11.10 Outbound History by VIN
The system must keep full outbound history per VIN.

---

## 12. Supplier Tracking Portal

### 12.1 Purpose
Provide self-service progress reporting by vendor/carrier.

### 12.2 Core Features
- Login
- Select delivery number
- Input pickup date
- Input receiving date
- Upload unit photo
- Upload BASTK photo
- Upload accessories photo
- Save multiple progress updates
- Final submit and lock

### 12.3 Business Rules
- carrier can only view assigned deliveries
- once final submitted, record is locked
- revisions require authorized reopen
- all uploads are audit logged

---

## 13. Invoicing Module

### 13.1 Carrier Invoice Submission
Required fields:
- invoice number
- invoice date
- multiple VIN selection
- dealer auto display
- shipping fee
- VAT
- withholding tax
- invoice document upload

### 13.2 Invoice Workflow
Suggested statuses:
- draft
- submitted
- under_review
- approved
- rejected
- processed
- paid
- completed

### 13.3 OEM / Subsidiary Invoice Status
Need:
- FSSC number
- status update
- status logs
- final payment completion visibility

### 13.4 Finance Controls
- no duplicate invoice number per supplier
- invoice cannot be approved without required attachment
- amount validation rules
- tax calculation configuration

---

## 14. Yard Management and RFID

### 14.1 Yard Layout
Entities:
- yard
- area
- zone
- row
- slot
- capacity
- usage type
- status

### 14.2 Yard Rule Engine
Rule dimensions:
- model
- variant
- priority
- storage constraints
- temporary/permanent area
- special campaign/event classification

### 14.3 RFID Features
- fixed reader events
- handheld stock-taking
- tag registration
- tag lifecycle
- zone detection
- event history
- mismatch alerts

### 14.4 Yard Stock-Taking
Use case:
- RFID handheld scan
- system stock compare
- physical verification
- discrepancy handling
- recount and approval

---

## 15. Master Data Requirements

## 15.1 KD Master
- Part master
- Packaging / case information
- Part parent-child structure
- Storage locations
- Storage barcode
- Warehouse master
- Unloading areas
- Transit areas
- Chery storage area
- Handal storage area

## 15.2 Vehicle Master
- Vehicle model
- Variant
- Color
- Vehicle status
- Temporary VDC area
- Yard row / slot structure
- Yard rules
- PDI checklist items
- Damage / maintenance reason codes

## 15.3 External Master
- Dealer
- Car carrier / towing company
- Ship / vessel information
- Invoice tax rules
- FSSC status mapping

## 15.4 Security Master
- User
- Role
- role-permission mapping
- plant access
- warehouse access
- yard access
- portal access

---

## 16. Final Data Model Blueprint

## 16.1 Common / Platform Tables
- companies
- plants
- warehouses
- external_warehouses
- storage_areas
- unloading_areas
- buffer_areas
- yard_sites
- users
- roles
- permissions
- role_permissions
- user_plant_accesses
- user_warehouse_accesses
- user_yard_accesses
- number_sequences
- attachments
- audit_logs
- notifications
- integration_configs
- integration_logs
- sync_retries
- status_codes
- reason_codes

## 16.2 WMS KD Master Tables
- part_categories
- uoms
- kd_parts
- kd_part_relationships
- packaging_types
- case_mark_rules
- storage_barcodes
- warehouse_zones
- storage_locations
- transit_locations
- cripple_reason_codes

## 16.3 WMS KD Transaction Tables
- kd_packing_list_headers
- kd_packing_list_items
- kd_arrivals
- kd_unloading_transactions
- kd_case_scans
- kd_storage_transfers
- kd_storage_histories
- kd_unpacking_headers
- kd_unpacking_items
- kd_qty_validations
- kd_buffer_movements
- kd_production_consumptions
- kd_quality_tests
- kd_reinspections
- kd_ng_products
- kd_traceability_logs
- kd_exception_logs

## 16.4 Vehicle Master Tables
- vehicle_models
- vehicle_variants
- vehicle_colors
- vehicle_statuses
- yard_areas
- yard_zones
- yard_rows
- yard_slots
- yard_rules
- pdi_templates
- pdi_template_items
- maintenance_types
- rfid_tags
- rfid_readers
- rfid_zones
- dealers
- carriers
- ships_vessels

## 16.5 Vehicle Transaction Tables
- vehicle_handover_headers
- vehicles
- vehicle_import_logs
- sap_vin_sync_logs
- vehicle_rfid_bindings
- vehicle_pdi_headers
- vehicle_pdi_items
- temporary_vdc_movements
- vehicle_storage_allocations
- vehicle_movements
- vehicle_location_histories
- vehicle_aging_records
- vehicle_maintenance_records
- vehicle_status_logs
- vehicle_stock_takes
- vehicle_stock_take_items

## 16.6 Outbound Tables
- outbound_requests
- outbound_request_vins
- outbound_types
- sales_orders
- sales_order_allocations
- delivery_orders
- outbound_pickings
- outbound_pdi_checks
- washing_status_updates
- actual_outbounds
- bastk_headers
- bastk_items
- carrier_confirmations

## 16.7 Supplier Tracking Tables
- supplier_portal_users
- supplier_delivery_updates
- supplier_delivery_update_photos
- supplier_final_submissions

## 16.8 Invoicing Tables
- invoice_headers
- invoice_items
- invoice_vins
- invoice_attachments
- invoice_status_logs
- fssc_updates
- payment_status_logs

## 16.9 Integration Tables
- dms_inbound_messages
- sap_outbound_messages
- hyvision_import_messages
- tms_messages
- fssc_messages
- rfid_events
- middleware_event_logs
- reconciliation_results

---

## 17. Key Table Field Design

### 17.1 kd_parts
- id
- uuid
- part_no
- part_name
- category_id
- uom_id
- barcode
- active
- created_by
- updated_by
- created_at
- updated_at

### 17.2 kd_packing_list_items
- id
- header_id
- packing_list_no
- case_mark_no
- part_no
- parent_part_no
- child_part_no
- expected_qty
- package_type_id
- current_status
- current_location_id
- import_batch_no

### 17.3 kd_case_scans
- id
- case_mark_no
- scan_type
- storage_barcode_id
- scan_area_type
- scan_area_id
- scanned_at
- scanned_by
- result_status
- remarks

### 17.4 kd_unpacking_items
- id
- unpacking_header_id
- case_mark_no
- part_id
- expected_qty
- actual_qty
- variance_qty
- validated_by
- validated_at

### 17.5 kd_ng_products
- id
- case_mark_no
- part_id
- location
- cripple_desc
- photo_attachment_id
- created_by
- created_at

### 17.6 vehicles
- id
- uuid
- vin
- engine_no
- model_id
- variant_id
- color_id
- production_date
- current_status_id
- current_area_id
- current_zone_id
- current_row_id
- current_slot_id
- current_rfid_tag_id
- aging_days
- sap_sync_status
- created_by
- updated_by

### 17.7 vehicle_rfid_bindings
- id
- vehicle_id
- rfid_tag_id
- binding_datetime
- binding_by
- status

### 17.8 vehicle_storage_allocations
- id
- vehicle_id
- yard_rule_id
- area_id
- zone_id
- row_id
- slot_id
- allocation_reason
- allocated_at
- allocated_by

### 17.9 outbound_requests
- id
- request_no
- request_source
- outbound_type_id
- dealer_id
- request_datetime
- status
- raw_payload

### 17.10 actual_outbounds
- id
- outbound_no
- vin
- vehicle_id
- carrier_id
- outbound_datetime
- destination
- override_carrier_flag
- completed_by

### 17.11 invoice_headers
- id
- invoice_no
- supplier_id
- invoice_date
- subtotal
- vat_amount
- withholding_tax_amount
- total_amount
- status
- fssc_no
- payment_status
- submitted_by

---

## 18. Status Design

### 18.1 KD Operational Status
- imported
- arrived_internal
- arrived_external
- unloaded_int
- unloaded_ext
- transit_ext
- stored_ext
- stored_unloading
- stored_chery
- stored_handal
- moved_unpacking
- unpacked
- quantity_validated
- buffered
- consumed_production
- qc_failed
- reinspection
- ng_recorded
- completed

### 18.2 Vehicle Status
- handed_over
- imported_from_hyvision
- uploaded_to_sap
- rfid_bound
- pdi_pending
- pdi_pass
- pdi_fail
- temporary_vdc
- stored_vdc
- allocated
- ready_outbound
- picked
- pre_dispatch_pdi
- washed
- actual_outbound
- carrier_confirmed
- invoice_submitted
- invoice_approved
- paid
- completed

### 18.3 Integration Status
- pending
- sent
- success
- failed
- retrying
- reconciled
- manually_closed

---

## 19. Business Rules

### 19.1 WMS KD Rules
1. Packing list item must exist before valid operational scan.
2. Case mark must be unique per shipment/import context.
3. Storage barcode must be valid and active.
4. Internal and external storage routes must follow configured path rules.
5. Quantity validation is mandatory at unpacking.
6. Any variance creates an exception record.
7. NG / cripple product must capture reason and location.
8. Production consumption must reference a valid source stock or unpacking event.

### 19.2 Vehicle Rules
1. VIN must be unique.
2. Vehicle cannot be outbound before mandatory status checkpoints are passed.
3. RFID tag cannot be active on more than one VIN.
4. Yard slot cannot exceed configured capacity.
5. Temporary VDC overflow must trigger alternative routing logic.
6. Actual outbound must log carrier and time.
7. Outbound history per VIN must be immutable.

### 19.3 Supplier Portal Rules
1. Vendor sees only assigned deliveries.
2. Final submit locks update.
3. Uploaded evidence is mandatory based on configurable policy.

### 19.4 Invoice Rules
1. Duplicate invoice number per supplier is not allowed.
2. One invoice can contain multiple VINs.
3. Tax calculation follows configurable tax master.
4. Status changes are fully logged.

### 19.5 Integration Rules
1. Every interface call must be logged.
2. Failed integration must support retry.
3. Reconciliation reports must be available.
4. Manual override or closure must be audited.

---

## 20. Non-Functional Requirements

- High availability
- Mobile-friendly for handheld devices
- Secure authentication and encrypted communication
- Role-based access control
- Audit logs
- Scalable design for higher volume
- Clean API architecture
- Retry and reconciliation support
- Fast searchable operations
- Production-grade logging and monitoring

---

## 21. Technical Architecture Recommendation

### 21.1 Recommended Stack
- Ruby 3.4.x
- Rails 8 or Rails 7.2+
- MariaDB / MySQL
- Bootstrap 5
- jQuery + DataTables
- Select2
- Redis + Sidekiq
- Devise
- CanCanCan
- PaperTrail or custom audit
- ActiveStorage
- REST API integrations
- Optional webhook receiver service
- Optional RFID middleware listener service

### 21.2 Application Layers
- Web UI
- Portal UI
- API layer
- Service layer
- Integration layer
- Background jobs
- Reporting layer
- Audit and monitoring layer

### 21.3 Suggested Rails Domain Modules
- Core
- MasterData
- WmsKd
- Vehicle
- Yard
- Outbound
- SupplierPortal
- Invoicing
- Integration
- Reporting
- Admin

### 21.4 Key Service Objects
- ImportPackingListService
- RegisterKdArrivalService
- ScanCaseMarkService
- TransferKdStorageService
- UnpackKdPartService
- ValidateUnpackingQtyService
- RecordCrippleProductService
- ConsumePartForProductionService
- ImportVehicleFromHyvisionService
- UploadVinToSapService
- BindRfidToVinService
- CompleteVehiclePdiService
- AllocateYardSlotService
- ProcessOutboundRequestService
- GenerateDeliveryOrderService
- ConfirmActualOutboundService
- SubmitSupplierDeliveryUpdateService
- SubmitCarrierInvoiceService
- SyncFsscStatusService
- RetryIntegrationMessageService

---

## 22. API and Integration Blueprint

### 22.1 Hyvision / Production
Inbound:
- vehicle data import
- VIN master payload
- production completion event

### 22.2 SAP
Outbound / sync:
- VIN upload
- sales order / GI related updates if needed
- reference sync

### 22.3 DMS
Inbound:
- sales order request
- VIN outbound request
- dealer information

### 22.4 TMS
Inbound or sync:
- KD shipment info
- shipment status
- carrier assignment references

### 22.5 FSSC
Outbound / sync:
- invoice data
- approval/payment status
- FSSC number

### 22.6 RFID Middleware
Inbound:
- tag reads
- zone events
- handheld stock-take scan events

### 22.7 Integration Design Controls
- request/response logging
- idempotency key strategy
- dead letter queue / retry queue
- reconciliation report
- manual resend
- error dashboard
- mapping and transformation layer

---

## 23. Dashboard and KPI Blueprint

### 23.1 Executive Dashboard
- total KD shipments today
- total cases in external/internal storage
- unresolved exceptions
- vehicles in temporary VDC
- current yard occupancy
- ready outbound vehicles
- invoice pending count
- integration error count

### 23.2 WMS KD Dashboard
- packing list imported today
- unloading in progress
- storage route bottlenecks
- unpacking variance
- production urgent items
- cripple product count

### 23.3 Vehicle Dashboard
- handover count
- PDI pending/pass/fail
- RFID binding pending
- temporary VDC occupancy
- aging by area
- available units by model

### 23.4 Supplier and Invoice Dashboard
- deliveries awaiting vendor update
- invoices draft/submitted/approved/paid
- carrier SLA performance
- outstanding proof uploads

### 23.5 Integration Dashboard
- message success/failure
- retry counts
- system latency
- unprocessed payload count

---

## 24. Reporting Blueprint

### 24.1 WMS KD Reports
- packing list import report
- case mark traceability
- unloading report
- storage movement report
- unpacking variance report
- production consumption report
- cripple/NG report
- exception report

### 24.2 Vehicle and Yard Reports
- vehicle inbound report
- VIN tracking report
- RFID binding report
- yard occupancy report
- aging report
- maintenance activity report
- stock-taking variance report
- outbound history by VIN

### 24.3 Supplier and Invoice Reports
- carrier progress report
- evidence completion report
- invoice submission report
- payment status report
- dealer shipping summary

### 24.4 Integration Reports
- sync log report
- retry report
- reconciliation report
- API error report

---

## 25. UI/UX Screen Blueprint

### 25.1 Main Screens
- Login
- Role-based Dashboard
- Menu-driven operations pages
- Scanner pages with large controls
- Exception workbench
- Integration monitor

### 25.2 WMS KD Screens
- Packing list import page
- Case mark monitor
- Arrival registration form
- Unloading scan page
- Storage barcode scan page
- Transfer storage form
- Unpacking page
- Qty validation page
- Buffer movement page
- Production consume page
- Cripple product page
- KD traceability search

### 25.3 Vehicle Screens
- Vehicle handover page
- VIN import monitor
- SAP upload monitor
- RFID binding page
- PDI page
- Temporary VDC page
- Allocation page
- Yard location map
- Aging monitor
- Maintenance record page

### 25.4 Outbound Screens
- DMS request monitor
- Outbound planning page
- Delivery order form
- Picking/PDI status page
- Actual outbound page
- BASTK print queue
- Carrier confirmation page

### 25.5 Supplier Portal Screens
- Delivery selection
- Update milestone page
- Upload photo page
- Final submit page

### 25.6 Invoice Screens
- Invoice create/edit
- VIN selection modal
- Tax calculation page
- Approval page
- Payment status page
- FSSC update page

---

## 26. Manual / SOP / Master Templates to Prepare

This section intentionally defines the supporting documents that should be created for successful implementation.

### 26.1 Business and Analysis Documents
- BRD (Business Requirements Document)
- SRS (Software Requirements Specification)
- Gap analysis
- Process flow master
- RACI matrix
- Approval matrix
- Exception matrix
- Integration specification

### 26.2 Master Data Templates
- KD part import template
- packaging/case mark template
- storage location template
- dealer master template
- carrier master template
- ship/vessel template
- vehicle model/variant/color template
- yard area/slot template
- status mapping template
- tax and invoice rule template

### 26.3 Operational SOP
- packing list import SOP
- KD arrival SOP
- unloading SOP
- storage scanning SOP
- unpacking SOP
- quantity validation SOP
- cripple product SOP
- vehicle handover SOP
- RFID binding SOP
- PDI SOP
- temporary VDC SOP
- outbound SOP
- supplier update SOP
- invoice submission SOP

### 26.4 User Manuals
- WMS KD operator manual
- external warehouse user manual
- PDI user manual
- VDC user manual
- supplier portal manual
- finance/invoice manual
- admin manual

### 26.5 Technical Documents
- solution architecture
- database design
- ERD
- API specifications
- retry and reconciliation concept
- hardware integration guide
- test scenario book
- UAT script
- cutover plan
- hypercare plan

---

## 27. Project Phases

### Phase 1 - Discovery and Requirement Confirmation
Outputs:
- confirmed process flow
- final master data scope
- integration inventory
- user role map
- workshop notes
- final module priority

### Phase 2 - Functional and Technical Design
Outputs:
- BRD
- SRS
- wireframe/mockup
- ERD
- field-level design
- API specs
- RFID design
- dashboard and report list

### Phase 3 - Core Development
Priority:
- platform core
- master data
- WMS KD
- vehicle handover
- PDI
- yard basic

### Phase 4 - Outbound and Portal Development
Priority:
- outbound request
- DO/BASTK
- carrier confirmation
- supplier portal
- invoicing

### Phase 5 - Integration and RFID
Priority:
- DMS
- SAP
- Hyvision
- FSSC
- RFID readers and handheld flow

### Phase 6 - Testing and UAT
- functional test
- integration test
- device test
- volume test
- UAT
- sign-off

### Phase 7 - Go-Live and Hypercare
- master migration
- opening data
- training
- cutover
- go-live support
- hypercare
- handover

---

## 28. MVP and Full Enterprise Scope

### 28.1 MVP Recommended
- master data
- packing list import
- KD arrival
- unloading scan
- storage scan
- unpacking and quantity validation
- cripple product record
- vehicle handover
- VIN import
- RFID binding
- PDI
- yard allocation
- outbound basic
- supplier update basic
- invoice basic
- integration logs basic

### 28.2 Full Enterprise Scope
- all yard rules
- event/media/manual outbound variants
- DO/BASTK advanced
- carrier portal complete
- invoice/payment/FSSC complete
- RFID automated zone tracking
- reconciliation dashboards
- advanced reporting
- SLA monitoring
- analytics and alerts

---

## 29. Acceptance Criteria

The solution is accepted when:
- KD inbound/outbound flows run end-to-end
- vehicle inbound/outbound flows run end-to-end
- yard allocation rules work correctly
- RFID registration and tracking work as designed
- supplier tracking is operational
- invoice flows are operational
- stock/system variance is within agreed threshold
- integrations are stable and documented
- users are trained
- manuals are delivered
- hypercare support is completed

---

## 30. AI Builder Generation Guidance

### 30.1 Recommended Generation Strategy
Do not generate the whole platform as one uncontrolled prompt.
Generate in controlled phases:

1. core platform and auth
2. master data
3. WMS KD
4. vehicle and yard
5. outbound
6. supplier portal
7. invoicing
8. integrations
9. reporting and dashboards

### 30.2 Generation Notes for AI
- Use domain-driven module separation
- Maintain strong service objects
- Keep transaction and status logs explicit
- Design every process as auditable
- Separate integration tables from business transaction tables
- Design scanner-friendly UI pages
- Use soft deletes only where appropriate
- Prefer background jobs for all interfaces
- Add configuration-driven status and rule tables

---

## 31. Implementation Risks and Controls

### Risks
- unclear master data
- changing business process mid-project
- weak mapping for external systems
- RFID device inconsistency
- incomplete yard definition
- inconsistent VIN feed
- uncontrolled scope growth

### Controls
- freeze process baseline
- create signed BRD/SRS
- define master templates early
- test device integration early
- separate phase 1 and phase 2 scope
- use UAT with real scenarios
- prepare reconciliation reports from the beginning

---

## 32. Final Recommendation

This project should be treated as a **modular enterprise operations platform**, not as a single simple warehouse app.

The best implementation strategy is:
1. formalize the SoW into final BRD/SRS,
2. build the platform core and master data first,
3. deliver WMS KD and vehicle/yard core,
4. add outbound, portal, and invoicing,
5. finalize integration and RFID automation.

This approach gives the highest probability that the generated and developed application can actually be used in production.

---

## 33. Final Deliverables to Create Next

The following documents should be generated next from this master blueprint:

1. ERD lengkap dan relasi detail
2. Data dictionary per table
3. Mockup UI per menu
4. API integration specification
5. SOP pack
6. Master data import templates
7. AI Builder super prompt per phase
8. Rails module-by-module technical blueprint
9. UAT scenario document
10. Implementation and cutover checklist

---

## 34. Closing

This document is the unified baseline for designing and building the customer-requested application.  
It merges the initial blueprint and the official customer process/scope into one coherent implementation foundation.

It is suitable for:
- internal planning,
- proposal refinement,
- software architecture,
- AI code generation,
- operational design,
- project delivery.
