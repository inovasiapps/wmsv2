# WMS KD + Vehicle Management
## Data Dictionary Lengkap, Relasi Detail, dan Field Form per Menu

Dokumen ini adalah lanjutan dari blueprint, ERD, dan mockup sebelumnya.
Fokus dokumen ini adalah:

1. Data dictionary per tabel inti
2. Relasi tabel detail
3. Field form per menu utama
4. Validation rules
5. Status workflow per transaksi
6. Catatan implementasi untuk AI Builder / developer

---

# 1. Prinsip desain data

Prinsip desain yang dipakai:

- Semua transaksi memakai `id` numeric dan `uuid` untuk integrasi eksternal
- Semua transaksi utama punya nomor dokumen (`*_no`)
- Semua tabel transaksi punya audit minimal:
  - `created_at`
  - `updated_at`
  - `created_by`
  - `updated_by`
- Semua lookup/master punya flag `active`
- Semua transaksi yang butuh approval punya:
  - `status`
  - `submitted_at`
  - `submitted_by`
  - `approved_at`
  - `approved_by`
- Semua movement harus bisa ditelusuri end-to-end

---

# 2. Common & Security Tables

## 2.1 users
Menyimpan user aplikasi internal maupun eksternal.

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | primary key |
| uuid | string(36) | yes | unique public identifier |
| company_id | bigint | no | multi-company jika dipakai |
| plant_id | bigint | no | plant / site user |
| name | string | yes | nama user |
| email | string | yes | unique |
| phone | string | no | nomor HP |
| encrypted_password | string | yes | auth |
| user_type | string | yes | internal / supplier / inspector / admin |
| employee_no | string | no | nomor induk |
| last_login_at | datetime | no | login terakhir |
| status | string | yes | active / inactive / locked |
| active | boolean | yes | default true |
| created_at | datetime | yes | audit |
| updated_at | datetime | yes | audit |

### Validasi
- email unik
- uuid unik
- user_type wajib valid enum
- status wajib valid enum

---

## 2.2 roles

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | primary key |
| code | string | yes | unique |
| name | string | yes | nama role |
| description | text | no | deskripsi |
| active | boolean | yes | status aktif |

---

## 2.3 permissions

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | primary key |
| module_code | string | yes | contoh: wms_parts |
| action_code | string | yes | read/create/update/delete/approve/export |
| name | string | yes | label |
| active | boolean | yes | status |

---

## 2.4 user_roles

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | primary key |
| user_id | bigint | yes | relasi user |
| role_id | bigint | yes | relasi role |
| plant_id | bigint | no | scope role |
| warehouse_id | bigint | no | scope warehouse |
| yard_area_id | bigint | no | scope yard |
| active | boolean | yes | status |

---

## 2.5 role_permissions

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | primary key |
| role_id | bigint | yes | role |
| permission_id | bigint | yes | permission |

---

## 2.6 attachments

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | primary key |
| uuid | string(36) | yes | unique |
| attachable_type | string | yes | polymorphic |
| attachable_id | bigint | yes | polymorphic id |
| category | string | yes | photo_invoice / bastk / damage / packing_list |
| file_name | string | yes | nama file |
| file_path | string | yes | path storage |
| file_size | bigint | no | size byte |
| content_type | string | no | mime type |
| uploaded_by | bigint | yes | user |
| uploaded_at | datetime | yes | waktu upload |

---

## 2.7 audit_logs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | primary key |
| user_id | bigint | no | actor |
| auditable_type | string | yes | model name |
| auditable_id | bigint | yes | model id |
| action | string | yes | create/update/delete/approve/sync |
| old_values_json | json | no | nilai lama |
| new_values_json | json | no | nilai baru |
| ip_address | string | no | ip |
| user_agent | text | no | browser/device |
| created_at | datetime | yes | waktu |

---

## 2.8 number_sequences

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | primary key |
| module_code | string | yes | receipt / putaway / issue / outbound |
| prefix | string | yes | contoh RCV |
| plant_code | string | no | kode plant |
| period_type | string | yes | monthly / yearly |
| current_value | integer | yes | last sequence |
| reset_rule | string | yes | rule reset |
| active | boolean | yes | status |

---

# 3. WMS Master Tables

## 3.1 part_categories

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | unique |
| name | string | yes | nama kategori |
| description | text | no | catatan |
| active | boolean | yes | status |

---

## 3.2 uoms

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | PCS/BOX/PALLET |
| name | string | yes | nama uom |
| active | boolean | yes | status |

---

## 3.3 suppliers

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| uuid | string(36) | yes | unique |
| code | string | yes | unique |
| name | string | yes | nama supplier |
| supplier_type | string | yes | part_supplier / carrier / towing |
| address | text | no | alamat |
| contact_person | string | no | PIC |
| phone | string | no | telepon |
| email | string | no | email |
| tax_no | string | no | NPWP / tax id |
| active | boolean | yes | status |

---

## 3.4 packaging_types

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | unique |
| name | string | yes | nama packaging |
| qty_per_box | decimal | no | isi box |
| qty_per_pallet | decimal | no | isi pallet |
| description | text | no | deskripsi |
| active | boolean | yes | status |

---

## 3.5 parts

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| uuid | string(36) | yes | unique |
| part_no | string | yes | unique |
| part_name | string | yes | nama part |
| part_alias | string | no | alias |
| part_category_id | bigint | yes | kategori |
| uom_id | bigint | yes | uom |
| packaging_type_id | bigint | no | packaging |
| barcode | string | no | barcode |
| qr_code | string | no | qr code |
| lot_required | boolean | yes | wajib lot |
| serial_required | boolean | yes | wajib serial |
| shelf_life_days | integer | no | umur simpan |
| min_stock | decimal(18,4) | no | minimum |
| max_stock | decimal(18,4) | no | maksimum |
| safety_stock | decimal(18,4) | no | safety |
| active | boolean | yes | status |
| created_by | bigint | no | user |
| updated_by | bigint | no | user |

### Validasi
- `part_no` unik
- `part_name` wajib
- `uom_id` wajib
- min/max/safety stock tidak boleh negatif

---

## 3.6 part_supplier_maps

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| part_id | bigint | yes | part |
| supplier_id | bigint | yes | supplier |
| supplier_part_no | string | no | kode supplier |
| is_primary | boolean | yes | supplier utama |
| active | boolean | yes | status |

---

## 3.7 warehouses

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| uuid | string(36) | yes | unique |
| code | string | yes | unique |
| name | string | yes | nama warehouse |
| warehouse_type | string | yes | internal / external / transit / buffer / unpacking |
| address | text | no | alamat |
| active | boolean | yes | status |

---

## 3.8 warehouse_areas

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| warehouse_id | bigint | yes | warehouse |
| code | string | yes | kode area |
| name | string | yes | nama area |
| area_type | string | yes | unloading / transit / storage / unpacking / buffer |
| active | boolean | yes | status |

---

## 3.9 warehouse_zones

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| warehouse_id | bigint | yes | warehouse |
| warehouse_area_id | bigint | no | area |
| code | string | yes | zone code |
| name | string | yes | zone name |
| active | boolean | yes | status |

---

## 3.10 warehouse_locations

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| warehouse_id | bigint | yes | warehouse |
| warehouse_area_id | bigint | no | area |
| warehouse_zone_id | bigint | no | zone |
| code | string | yes | unique per warehouse |
| rack_no | string | no | rack |
| row_no | string | no | row |
| level_no | string | no | level |
| bin_type | string | no | pallet/bin/floor |
| capacity_qty | decimal(18,4) | no | kapasitas qty |
| capacity_volume | decimal(18,4) | no | kapasitas volume |
| active | boolean | yes | status |

---

## 3.11 inventory_statuses

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | AVAILABLE/RESERVED/BLOCKED/QC |
| name | string | yes | nama |
| available_flag | boolean | yes | bisa issue? |
| active | boolean | yes | status |

---

## 3.12 qc_statuses

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | PENDING/PASS/PARTIAL/REJECT |
| name | string | yes | nama |
| active | boolean | yes | status |

---

## 3.13 production_lines

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | unique |
| name | string | yes | line name |
| area_name | string | no | area |
| active | boolean | yes | status |

---

## 3.14 reason_codes

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| module_code | string | yes | inventory / vehicle / finance |
| code | string | yes | unique per module |
| name | string | yes | nama alasan |
| reason_type | string | yes | adjustment / hold / movement / damage |
| active | boolean | yes | status |

---

# 4. WMS Transaction Tables

## 4.1 kd_shipments

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| uuid | string(36) | yes | unique |
| shipment_no | string | yes | nomor shipment |
| shipment_type | string | yes | import/local/transfer |
| source_ref_no | string | no | ref dari TMS/manual |
| supplier_id | bigint | no | supplier |
| vessel_name | string | no | kapal |
| eta_date | date | no | ETA |
| etd_date | date | no | ETD |
| arrival_date | date | no | tanggal tiba |
| status | string | yes | draft/imported/arrived/closed |
| created_by | bigint | no | user |

---

## 4.2 packing_list_headers

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| kd_shipment_id | bigint | no | shipment |
| packing_list_no | string | yes | nomor PL |
| packing_date | date | no | tanggal |
| source_system | string | no | api/manual/import |
| import_file_name | string | no | file |
| import_status | string | yes | draft/validated/imported/failed |
| uploaded_by | bigint | no | user |

---

## 4.3 packing_list_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| packing_list_header_id | bigint | yes | header |
| line_no | integer | yes | urutan |
| case_mark_no | string | yes | case mark |
| parent_case_mark_no | string | no | parent-child packaging |
| packaging_level | string | no | pallet/box/item |
| part_id | bigint | no | part |
| part_no | string | yes | snapshot |
| part_name | string | no | snapshot |
| expected_qty | decimal(18,4) | yes | qty expected |
| uom_code | string | no | snapshot |
| expected_warehouse_id | bigint | no | tujuan default |
| expected_location_code | string | no | loc default |
| remarks | text | no | catatan |

### Validasi
- `case_mark_no` wajib
- kombinasi `packing_list_header_id + line_no` unik

---

## 4.4 receipts

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| uuid | string(36) | yes | unique |
| receipt_no | string | yes | nomor receipt |
| warehouse_id | bigint | yes | warehouse |
| receipt_type | string | yes | internal/external/transit/manual |
| source_type | string | yes | packing_list/shipment/manual |
| source_ref_no | string | no | referensi |
| supplier_id | bigint | no | supplier |
| receipt_date | datetime | yes | tanggal receipt |
| status | string | yes | draft/submitted/qc_pending/completed/cancelled |
| remarks | text | no | catatan |
| received_by | bigint | no | user |
| submitted_at | datetime | no | submit time |
| submitted_by | bigint | no | user |

---

## 4.5 receipt_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| receipt_id | bigint | yes | header |
| packing_list_item_id | bigint | no | PL item |
| line_no | integer | yes | urutan |
| part_id | bigint | yes | part |
| case_mark_no | string | yes | case mark |
| expected_qty | decimal(18,4) | no | expected |
| received_qty | decimal(18,4) | yes | diterima |
| damaged_qty | decimal(18,4) | yes | rusak |
| shortage_qty | decimal(18,4) | yes | kurang |
| qc_status_id | bigint | no | qc status |
| inventory_status_id | bigint | no | inv status |
| unpack_required | boolean | yes | butuh unpack |
| remarks | text | no | catatan |

### Rule
- `received_qty >= 0`
- `damaged_qty >= 0`
- `shortage_qty >= 0`

---

## 4.6 qc_inspections

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| uuid | string(36) | yes | unique |
| qc_no | string | yes | nomor QC |
| receipt_id | bigint | yes | receipt |
| inspection_date | datetime | yes | tanggal |
| result | string | yes | pass/partial/reject |
| inspector_id | bigint | yes | user |
| remarks | text | no | catatan |
| status | string | yes | draft/submitted/completed |

---

## 4.7 qc_inspection_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| qc_inspection_id | bigint | yes | header |
| receipt_item_id | bigint | yes | item receipt |
| accepted_qty | decimal(18,4) | yes | qty diterima |
| rejected_qty | decimal(18,4) | yes | qty reject |
| qc_status_id | bigint | yes | status |
| notes | text | no | catatan |

---

## 4.8 putaways

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| uuid | string(36) | yes | unique |
| putaway_no | string | yes | nomor putaway |
| warehouse_id | bigint | yes | warehouse |
| putaway_date | datetime | yes | tanggal |
| status | string | yes | draft/in_progress/completed/cancelled |
| performed_by | bigint | no | user |

---

## 4.9 putaway_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| putaway_id | bigint | yes | header |
| receipt_item_id | bigint | yes | item sumber |
| part_id | bigint | yes | part |
| case_mark_no | string | yes | case mark |
| destination_location_id | bigint | yes | lokasi tujuan |
| putaway_qty | decimal(18,4) | yes | qty |
| remarks | text | no | catatan |

---

## 4.10 inventories
Tabel saldo stok saat ini.

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| part_id | bigint | yes | part |
| warehouse_id | bigint | yes | warehouse |
| warehouse_area_id | bigint | no | area |
| warehouse_zone_id | bigint | no | zone |
| location_id | bigint | yes | lokasi |
| case_mark_no | string | no | case mark |
| lot_no | string | no | lot |
| serial_no | string | no | serial |
| inventory_status_id | bigint | yes | status |
| qty_on_hand | decimal(18,4) | yes | total fisik |
| qty_available | decimal(18,4) | yes | tersedia |
| qty_reserved | decimal(18,4) | yes | ter-reserve |
| qty_blocked | decimal(18,4) | yes | diblok |
| qty_damaged | decimal(18,4) | yes | rusak |
| received_at | datetime | no | waktu terima |
| expiry_date | date | no | expiry |

### Catatan
- Bisa dibuat 1 row per kombinasi:
  - part
  - location
  - case mark
  - lot
  - serial
  - status

---

## 4.11 inventory_lots

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| inventory_id | bigint | yes | inventory |
| lot_no | string | yes | nomor lot |
| manufacture_date | date | no | tanggal produksi |
| expiry_date | date | no | expiry |
| qty | decimal(18,4) | yes | qty |

---

## 4.12 inventory_movements
Ledger pergerakan stok.

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| uuid | string(36) | yes | unique |
| movement_no | string | yes | nomor movement |
| movement_type | string | yes | receipt/putaway/transfer/adjustment/issue/return/unpack |
| reference_type | string | yes | source document type |
| reference_id | bigint | yes | source document id |
| part_id | bigint | yes | part |
| inventory_id | bigint | no | inventory row |
| source_warehouse_id | bigint | no | asal wh |
| source_location_id | bigint | no | asal loc |
| destination_warehouse_id | bigint | no | tujuan wh |
| destination_location_id | bigint | no | tujuan loc |
| case_mark_no | string | no | case mark |
| lot_no | string | no | lot |
| qty | decimal(18,4) | yes | qty |
| balance_after | decimal(18,4) | no | saldo sesudah |
| movement_at | datetime | yes | tanggal gerak |
| performed_by | bigint | no | user |
| remarks | text | no | catatan |

---

## 4.13 transfers

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| transfer_no | string | yes | nomor transfer |
| transfer_type | string | yes | location / warehouse / area |
| source_warehouse_id | bigint | yes | asal |
| destination_warehouse_id | bigint | yes | tujuan |
| transfer_date | datetime | yes | tanggal |
| reason_code_id | bigint | no | alasan |
| status | string | yes | draft/submitted/completed/cancelled |
| created_by | bigint | no | user |

---

## 4.14 transfer_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| transfer_id | bigint | yes | header |
| part_id | bigint | yes | part |
| case_mark_no | string | no | case mark |
| lot_no | string | no | lot |
| source_location_id | bigint | yes | asal loc |
| destination_location_id | bigint | yes | tujuan loc |
| qty | decimal(18,4) | yes | qty |
| remarks | text | no | catatan |

---

## 4.15 stock_adjustments

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| adjustment_no | string | yes | nomor adjustment |
| warehouse_id | bigint | yes | warehouse |
| adjustment_date | datetime | yes | tanggal |
| reason_code_id | bigint | yes | alasan |
| status | string | yes | draft/submitted/approved/rejected/posted |
| requested_by | bigint | yes | user |
| approved_by | bigint | no | approver |
| approved_at | datetime | no | waktu approval |
| remarks | text | no | catatan |

---

## 4.16 stock_adjustment_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| stock_adjustment_id | bigint | yes | header |
| inventory_id | bigint | yes | inventory |
| system_qty | decimal(18,4) | yes | qty system |
| actual_qty | decimal(18,4) | yes | qty aktual |
| variance_qty | decimal(18,4) | yes | selisih |
| notes | text | no | catatan |

---

## 4.17 cycle_counts

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| count_no | string | yes | nomor count |
| warehouse_id | bigint | yes | warehouse |
| scope_type | string | yes | warehouse/zone/location/part |
| scope_ref_id | bigint | no | ref scope |
| schedule_date | date | yes | jadwal |
| count_date | date | no | actual date |
| status | string | yes | scheduled/in_progress/submitted/approved/posted |
| created_by | bigint | yes | user |

---

## 4.18 cycle_count_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| cycle_count_id | bigint | yes | header |
| inventory_id | bigint | yes | inventory |
| system_qty | decimal(18,4) | yes | system |
| count_qty | decimal(18,4) | yes | hitung |
| variance_qty | decimal(18,4) | yes | selisih |
| status | string | yes | match/variance |
| counted_by | bigint | no | user |

---

## 4.19 stock_opnames

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| opname_no | string | yes | nomor opname |
| warehouse_id | bigint | yes | warehouse |
| start_date | date | yes | mulai |
| end_date | date | no | selesai |
| freeze_scope | string | yes | all/zone/location/part |
| status | string | yes | draft/frozen/counting/recount/approved/posted |
| variance_total | decimal(18,4) | no | total variance |
| created_by | bigint | yes | user |
| approved_by | bigint | no | user |

---

## 4.20 stock_opname_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| stock_opname_id | bigint | yes | header |
| inventory_id | bigint | yes | inventory |
| system_qty | decimal(18,4) | yes | system |
| count_qty_1 | decimal(18,4) | no | first count |
| count_qty_2 | decimal(18,4) | no | recount |
| final_qty | decimal(18,4) | no | final |
| variance_qty | decimal(18,4) | no | variance |
| status | string | yes | pending/match/variance/approved |

---

## 4.21 kitting_orders

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| kitting_no | string | yes | nomor kitting |
| request_no | string | no | ref request |
| production_line_id | bigint | yes | line |
| schedule_date | date | yes | schedule |
| kitting_type | string | yes | by_shift/by_order/by_vehicle/by_batch |
| status | string | yes | draft/released/picking/partial/completed/issued |
| requested_by | bigint | no | user |
| approved_by | bigint | no | user |

---

## 4.22 kitting_order_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| kitting_order_id | bigint | yes | header |
| part_id | bigint | yes | part |
| required_qty | decimal(18,4) | yes | kebutuhan |
| picked_qty | decimal(18,4) | yes | dipick |
| shortage_qty | decimal(18,4) | yes | shortage |
| status | string | yes | open/partial/complete |

---

## 4.23 picking_lists

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| picking_no | string | yes | nomor picking |
| kitting_order_id | bigint | no | ref kitting |
| warehouse_id | bigint | yes | warehouse |
| status | string | yes | draft/released/in_progress/completed |
| created_by | bigint | no | user |

---

## 4.24 picking_list_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| picking_list_id | bigint | yes | header |
| part_id | bigint | yes | part |
| source_location_id | bigint | yes | lokasi |
| case_mark_no | string | no | case mark |
| lot_no | string | no | lot |
| required_qty | decimal(18,4) | yes | kebutuhan |
| picked_qty | decimal(18,4) | yes | hasil pick |

---

## 4.25 issue_headers

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| issue_no | string | yes | nomor issue |
| issue_date | datetime | yes | tanggal |
| production_line_id | bigint | yes | line |
| issue_type | string | yes | kitting/manual/urgent |
| reference_no | string | no | ref |
| status | string | yes | draft/posted/cancelled |
| issued_by | bigint | no | user |

---

## 4.26 issue_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| issue_header_id | bigint | yes | header |
| part_id | bigint | yes | part |
| source_location_id | bigint | yes | asal |
| case_mark_no | string | no | case mark |
| lot_no | string | no | lot |
| qty | decimal(18,4) | yes | qty |
| destination_line_id | bigint | yes | line |
| remarks | text | no | catatan |

---

## 4.27 production_returns

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| return_no | string | yes | nomor return |
| return_date | datetime | yes | tanggal |
| production_line_id | bigint | yes | line |
| status | string | yes | draft/qc_pending/posted |
| returned_by | bigint | no | user |

---

## 4.28 production_return_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| production_return_id | bigint | yes | header |
| part_id | bigint | yes | part |
| case_mark_no | string | no | case mark |
| lot_no | string | no | lot |
| qty | decimal(18,4) | yes | qty |
| return_condition | string | yes | good/damaged/block |
| destination_location_id | bigint | no | lokasi tujuan |

---

## 4.29 cripple_products

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| receipt_item_id | bigint | no | sumber receipt |
| production_return_item_id | bigint | no | sumber return |
| part_id | bigint | yes | part |
| case_mark_no | string | no | case mark |
| qty | decimal(18,4) | yes | qty |
| reason_code_id | bigint | yes | alasan |
| remarks | text | no | catatan |
| recorded_at | datetime | yes | waktu |
| recorded_by | bigint | no | user |

---

## 4.30 shortages

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| source_type | string | yes | receipt/kitting/issue/opname |
| source_id | bigint | yes | ref |
| part_id | bigint | yes | part |
| expected_qty | decimal(18,4) | yes | expected |
| actual_qty | decimal(18,4) | yes | actual |
| shortage_qty | decimal(18,4) | yes | shortage |
| status | string | yes | open/investigating/closed |
| created_at | datetime | yes | waktu |

---

# 5. Vehicle Master Tables

## 5.1 vehicle_models

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | unique |
| name | string | yes | model name |
| brand | string | yes | brand |
| body_type | string | no | SUV/MPV/etc |
| active | boolean | yes | status |

---

## 5.2 vehicle_variants

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| vehicle_model_id | bigint | yes | model |
| code | string | yes | code |
| name | string | yes | nama |
| engine_type | string | no | engine |
| transmission | string | no | AT/MT |
| fuel_type | string | no | bensin/EV/etc |
| active | boolean | yes | status |

---

## 5.3 vehicle_colors

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | code |
| name | string | yes | nama warna |
| active | boolean | yes | status |

---

## 5.4 vehicle_statuses

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | CREATED/YARD_IN/PARKED/HOLD/READY/OUT |
| name | string | yes | nama |
| category | string | yes | inbound/yard/inspection/outbound |
| active | boolean | yes | status |

---

## 5.5 hold_reasons

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | code |
| name | string | yes | reason |
| active | boolean | yes | status |

---

## 5.6 damage_types

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | code |
| name | string | yes | nama kerusakan |
| severity_level | string | no | minor/major/critical |
| active | boolean | yes | status |

---

## 5.7 inspection_templates

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | template code |
| name | string | yes | template name |
| inspection_type | string | yes | PDI/washing/reinspection |
| active | boolean | yes | status |

---

## 5.8 inspection_template_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| inspection_template_id | bigint | yes | template |
| line_no | integer | yes | urutan |
| item_name | string | yes | nama item |
| item_type | string | yes | checkbox/input/photo |
| required_flag | boolean | yes | wajib? |
| active | boolean | yes | status |

---

## 5.9 dealers

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | unique |
| name | string | yes | dealer |
| city | string | no | kota |
| address | text | no | alamat |
| active | boolean | yes | status |

---

## 5.10 car_carriers

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| supplier_id | bigint | no | link ke suppliers jika digabung |
| code | string | yes | unique |
| name | string | yes | nama carrier |
| contact_person | string | no | PIC |
| phone | string | no | phone |
| active | boolean | yes | status |

---

## 5.11 towing_companies

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | unique |
| name | string | yes | nama towing |
| active | boolean | yes | status |

---

## 5.12 destinations

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | unique |
| name | string | yes | tujuan |
| destination_type | string | yes | dealer/yard/event/manual |
| city | string | no | kota |
| active | boolean | yes | status |

---

## 5.13 yard_areas

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | unique |
| name | string | yes | nama area |
| site_type | string | yes | handal/chery/temp_vdc |
| capacity_unit | integer | no | kapasitas unit |
| active | boolean | yes | status |

---

## 5.14 yard_zones

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| yard_area_id | bigint | yes | area |
| code | string | yes | code |
| name | string | yes | nama zone |
| capacity_unit | integer | no | kapasitas |
| active | boolean | yes | status |

---

## 5.15 yard_slots

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| yard_area_id | bigint | yes | area |
| yard_zone_id | bigint | no | zone |
| slot_code | string | yes | unique per area |
| row_no | string | no | row |
| column_no | string | no | col |
| slot_type | string | no | regular/loading/hold |
| capacity_unit | integer | yes | kapasitas |
| occupied_unit | integer | yes | current occupancy |
| active | boolean | yes | status |

---

## 5.16 yard_rules

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| yard_area_id | bigint | yes | area |
| rule_name | string | yes | nama rule |
| model_id | bigint | no | model khusus |
| variant_id | bigint | no | variant khusus |
| priority_no | integer | yes | prioritas |
| storage_constraint_json | json | no | rule constraint |
| active | boolean | yes | status |

---

# 6. Vehicle Transaction Tables

## 6.1 vehicles

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| uuid | string(36) | yes | unique |
| vin | string | yes | unique |
| engine_no | string | no | engine |
| vehicle_model_id | bigint | yes | model |
| vehicle_variant_id | bigint | yes | variant |
| vehicle_color_id | bigint | yes | warna |
| production_date | date | no | tanggal produksi |
| source_line_id | bigint | no | line |
| current_status_id | bigint | yes | status |
| current_yard_slot_id | bigint | no | slot saat ini |
| hold_flag | boolean | yes | hold? |
| washing_status | string | no | pending/done |
| pdi_status | string | no | pending/pass/fail |
| outbound_status | string | no | none/planned/outbound |
| active | boolean | yes | status |

### Validasi
- VIN unik
- model, variant, warna wajib
- slot boleh null saat baru import

---

## 6.2 vehicle_imports

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| batch_no | string | yes | batch import |
| source_system | string | yes | hyvision/manual/api |
| import_date | datetime | yes | waktu import |
| total_rows | integer | yes | total |
| success_rows | integer | yes | sukses |
| failed_rows | integer | yes | gagal |
| status | string | yes | processing/completed/failed |
| imported_by | bigint | no | user |

---

## 6.3 vehicle_handovers

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| handover_no | string | yes | nomor handover |
| vehicle_id | bigint | yes | kendaraan |
| handover_date | datetime | yes | tanggal |
| source_line_id | bigint | no | source |
| target_yard_area_id | bigint | no | tujuan |
| status | string | yes | created/received/completed |
| remarks | text | no | catatan |

---

## 6.4 rfid_tags

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| epc_code | string | yes | unique |
| tag_code | string | yes | unique |
| tag_type | string | yes | windshield/card/etc |
| status | string | yes | new/active/inactive/lost/damaged |
| activated_at | datetime | no | aktif |
| deactivated_at | datetime | no | nonaktif |

---

## 6.5 vin_rfid_bindings

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| vehicle_id | bigint | yes | vehicle |
| rfid_tag_id | bigint | yes | tag |
| bind_date | datetime | yes | bind time |
| bind_by | bigint | no | user |
| active_flag | boolean | yes | binding aktif |

### Rule
- hanya 1 active binding per vehicle
- hanya 1 active binding per tag

---

## 6.6 vehicle_inbounds

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| inbound_no | string | yes | nomor inbound |
| vehicle_id | bigint | yes | vehicle |
| inbound_date | datetime | yes | tanggal |
| inbound_source | string | yes | production/temp_vdc/transfer |
| target_yard_area_id | bigint | yes | target |
| status | string | yes | draft/verified/completed |
| verified_by | bigint | no | user |

---

## 6.7 vehicle_positionings

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| positioning_no | string | yes | nomor positioning |
| vehicle_id | bigint | yes | vehicle |
| yard_slot_id | bigint | yes | slot |
| positioned_at | datetime | yes | waktu |
| positioned_by | bigint | no | user |
| remarks | text | no | catatan |

---

## 6.8 vehicle_movements

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| movement_no | string | yes | nomor move |
| vehicle_id | bigint | yes | vehicle |
| source_slot_id | bigint | no | asal |
| destination_slot_id | bigint | yes | tujuan |
| movement_reason | string | yes | relocation/pdi/loading/repair |
| moved_at | datetime | yes | waktu |
| moved_by | bigint | no | user |
| remarks | text | no | catatan |

---

## 6.9 vehicle_status_logs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| vehicle_id | bigint | yes | vehicle |
| old_status_id | bigint | no | status lama |
| new_status_id | bigint | yes | status baru |
| changed_at | datetime | yes | waktu |
| changed_by | bigint | no | user |
| source_type | string | no | system/manual/api |
| source_ref_id | bigint | no | ref |

---

## 6.10 vehicle_hold_logs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| vehicle_id | bigint | yes | vehicle |
| hold_reason_id | bigint | yes | reason |
| hold_status | string | yes | hold/released |
| hold_at | datetime | no | hold time |
| hold_by | bigint | no | user |
| released_at | datetime | no | release time |
| released_by | bigint | no | user |
| remarks | text | no | catatan |

---

## 6.11 vehicle_pdis

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| pdi_no | string | yes | nomor PDI |
| vehicle_id | bigint | yes | vehicle |
| inspection_template_id | bigint | yes | template |
| result | string | yes | pass/fail/partial |
| washing_status | string | no | pending/done |
| checked_at | datetime | yes | waktu |
| checked_by | bigint | no | user |
| remarks | text | no | catatan |

---

## 6.12 vehicle_pdi_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| vehicle_pdi_id | bigint | yes | header |
| inspection_template_item_id | bigint | yes | item template |
| result_value | string | yes | ok/ng/text |
| notes | text | no | catatan |

---

## 6.13 vehicle_damages

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| damage_no | string | yes | nomor damage |
| vehicle_id | bigint | yes | vehicle |
| damage_type_id | bigint | yes | type |
| location_on_vehicle | string | yes | lokasi |
| severity | string | yes | minor/major/critical |
| status | string | yes | open/repairing/resolved |
| reported_at | datetime | yes | waktu |
| reported_by | bigint | no | user |
| remarks | text | no | catatan |

---

## 6.14 repair_requests

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| repair_no | string | yes | nomor repair |
| vehicle_damage_id | bigint | yes | source damage |
| vehicle_id | bigint | yes | vehicle |
| request_date | datetime | yes | tanggal |
| repair_status | string | yes | open/in_progress/completed |
| requested_by | bigint | no | user |
| completed_at | datetime | no | selesai |

---

## 6.15 repair_actions

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| repair_request_id | bigint | yes | repair |
| action_date | datetime | yes | tanggal |
| action_notes | text | no | tindakan |
| performed_by | bigint | no | user |

---

## 6.16 yard_stock_takes

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| stock_take_no | string | yes | nomor stock take |
| yard_area_id | bigint | yes | area |
| stock_take_date | date | yes | tanggal |
| method | string | yes | RFID/manual |
| status | string | yes | draft/in_progress/completed/reconciled |
| created_by | bigint | no | user |

---

## 6.17 yard_stock_take_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| yard_stock_take_id | bigint | yes | header |
| vehicle_id | bigint | no | vehicle |
| expected_slot_id | bigint | no | slot system |
| found_slot_id | bigint | no | slot fisik |
| found_flag | boolean | yes | ditemukan |
| notes | text | no | catatan |

---

## 6.18 vehicle_maintenance_logs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| vehicle_id | bigint | yes | vehicle |
| maintenance_type | string | yes | periodic/battery/washing/etc |
| scheduled_date | date | no | jadwal |
| performed_date | date | no | actual |
| status | string | yes | scheduled/completed/overdue |
| notes | text | no | catatan |

---

## 6.19 outbound_requests

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| request_no | string | yes | nomor request |
| source_system | string | yes | DMS/manual |
| outbound_type | string | yes | sales_order/media/manual |
| sales_order_no | string | no | SO |
| request_date | datetime | yes | tanggal |
| dealer_id | bigint | no | dealer |
| status | string | yes | new/processed/cancelled |
| raw_payload_json | json | no | original payload |

---

## 6.20 outbound_orders

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| outbound_no | string | yes | nomor outbound |
| outbound_type | string | yes | sales_order/media/manual |
| request_source | string | yes | DMS/manual |
| outbound_request_id | bigint | no | source request |
| dealer_id | bigint | no | dealer |
| carrier_id | bigint | no | carrier |
| destination_id | bigint | no | tujuan |
| outbound_date | date | no | tanggal |
| status | string | yes | draft/picking/planned/outbound/completed/cancelled |
| sales_order_no | string | no | SO |
| delivery_order_no | string | no | DO |
| created_by | bigint | no | user |

---

## 6.21 outbound_order_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| outbound_order_id | bigint | yes | header |
| vehicle_id | bigint | yes | vehicle |
| vin | string | yes | snapshot |
| sequence_no | integer | no | urutan |
| pick_status | string | yes | pending/picked |
| load_status | string | yes | pending/loaded |
| outbound_status | string | yes | pending/outbound |

---

## 6.22 delivery_orders

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| delivery_order_no | string | yes | nomor DO |
| outbound_order_id | bigint | yes | outbound |
| issue_date | date | yes | tanggal |
| printed_at | datetime | no | waktu print |
| printed_by | bigint | no | user |
| status | string | yes | draft/printed/released |

---

## 6.23 actual_outbounds

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| actual_outbound_no | string | yes | nomor actual outbound |
| outbound_order_id | bigint | yes | outbound |
| actual_outbound_date | datetime | yes | tanggal actual |
| carrier_id | bigint | no | carrier |
| gate_no | string | no | gate |
| confirmed_by | bigint | no | user |
| remarks | text | no | catatan |

---

## 6.24 gate_outs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| gate_out_no | string | yes | nomor gate out |
| vehicle_id | bigint | yes | vehicle |
| actual_outbound_id | bigint | no | outbound |
| gate_out_time | datetime | yes | waktu |
| gate_no | string | no | gate |
| verified_by | bigint | no | user |

---

## 6.25 bastk_batches

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| bastk_batch_no | string | yes | nomor batch |
| outbound_order_id | bigint | yes | outbound |
| print_count | integer | yes | jumlah print |
| printed_at | datetime | no | waktu print |
| printed_by | bigint | no | user |

---

## 6.26 bastk_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| bastk_batch_id | bigint | yes | batch |
| vehicle_id | bigint | yes | vehicle |
| vin | string | yes | snapshot |
| signed_flag | boolean | yes | signed? |

---

# 7. Supplier & Finance Tables

## 7.1 supplier_delivery_updates

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| delivery_update_no | string | yes | nomor update |
| carrier_id | bigint | yes | carrier |
| delivery_order_id | bigint | no | DO |
| pickup_date | date | no | pickup |
| receiving_date | date | no | receiving |
| status | string | yes | on_delivery/received/completed/final_submitted |
| final_submitted_flag | boolean | yes | lock data |
| updated_by | bigint | no | user |

---

## 7.2 supplier_delivery_photos

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| supplier_delivery_update_id | bigint | yes | update |
| photo_type | string | yes | unit/bastk/accessories |
| attachment_id | bigint | yes | file |

---

## 7.3 carrier_invoice_headers

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| invoice_no | string | yes | unique |
| carrier_id | bigint | yes | carrier |
| invoice_date | date | yes | tanggal |
| tax_base_amount | decimal(18,2) | yes | DPP |
| vat_amount | decimal(18,2) | yes | PPN |
| withholding_amount | decimal(18,2) | yes | PPh |
| total_amount | decimal(18,2) | yes | total |
| payment_status | string | yes | submitted/processed/paid/completed |
| fssc_no | string | no | FSSC number |
| status | string | yes | draft/submitted/approved/rejected |
| submitted_by | bigint | no | user |

---

## 7.4 carrier_invoice_items

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| carrier_invoice_header_id | bigint | yes | header |
| vehicle_id | bigint | yes | vehicle |
| outbound_order_id | bigint | no | outbound |
| vin | string | yes | snapshot |
| dealer_id | bigint | no | dealer |
| shipping_fee | decimal(18,2) | yes | biaya kirim |
| remarks | text | no | catatan |

---

## 7.5 invoice_approval_logs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| carrier_invoice_header_id | bigint | yes | invoice |
| old_status | string | no | status lama |
| new_status | string | yes | status baru |
| changed_by | bigint | no | user |
| changed_at | datetime | yes | waktu |
| notes | text | no | catatan |

---

## 7.6 oem_invoice_status_logs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| carrier_invoice_header_id | bigint | yes | invoice |
| status | string | yes | processed/paid/completed |
| fssc_no | string | no | nomor FSSC |
| changed_at | datetime | yes | waktu |
| changed_by | bigint | no | user |

---

## 7.7 fssc_status_syncs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| carrier_invoice_header_id | bigint | yes | invoice |
| request_payload | json | no | payload |
| response_payload | json | no | response |
| sync_status | string | yes | success/failed/retry |
| synced_at | datetime | no | waktu sync |

---

# 8. Integration Tables

## 8.1 integration_endpoints

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| code | string | yes | DMS/SAP/TMS/FSSC/HYVISION/RFID |
| name | string | yes | nama |
| base_url | string | no | url |
| http_method | string | no | GET/POST |
| auth_type | string | no | bearer/basic/api_key |
| active | boolean | yes | status |

---

## 8.2 integration_jobs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| integration_endpoint_id | bigint | yes | endpoint |
| integration_type | string | yes | inbound/outbound |
| source_module | string | yes | vehicle/wms/finance |
| payload_ref | string | no | ref id |
| request_payload | json | no | req |
| response_payload | json | no | res |
| status | string | yes | queued/processing/success/failed/retry |
| retry_count | integer | yes | retry ke |
| next_retry_at | datetime | no | jadwal retry |
| created_at | datetime | yes | waktu |

---

## 8.3 integration_logs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| integration_job_id | bigint | yes | job |
| log_type | string | yes | info/error/debug |
| message | text | yes | pesan |
| created_at | datetime | yes | waktu |

---

## 8.4 api_request_logs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| endpoint_code | string | yes | code endpoint |
| request_method | string | yes | GET/POST |
| request_url | text | yes | url |
| request_headers | json | no | headers |
| request_body | json | no | body |
| response_status | integer | no | http code |
| response_body | json | no | response |
| requested_at | datetime | yes | waktu |

---

## 8.5 retry_queues

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| queue_type | string | yes | integration/rfid/dms/sap |
| reference_type | string | yes | job/document |
| reference_id | bigint | yes | ref |
| status | string | yes | queued/retrying/done/failed |
| retry_count | integer | yes | jumlah retry |
| scheduled_at | datetime | yes | next retry |

---

## 8.6 rfid_reader_events

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| reader_code | string | yes | reader |
| event_type | string | yes | gate_in/gate_out/zone_read |
| epc_code | string | yes | tag EPC |
| vehicle_id | bigint | no | linked vehicle |
| read_at | datetime | yes | waktu |
| payload_json | json | no | raw payload |
| process_status | string | yes | new/processed/failed |

---

## 8.7 rfid_handheld_events

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| device_code | string | yes | handheld |
| event_type | string | yes | stock_take/verify/bind |
| epc_code | string | no | tag |
| vin | string | no | vin |
| read_at | datetime | yes | waktu |
| payload_json | json | no | raw data |
| process_status | string | yes | new/processed/failed |

---

## 8.8 rfid_tag_lifecycle_logs

| Field | Type | Required | Keterangan |
|---|---|---:|---|
| id | bigint | yes | PK |
| rfid_tag_id | bigint | yes | tag |
| lifecycle_status | string | yes | new/bound/unbound/lost/damaged/retired |
| changed_at | datetime | yes | waktu |
| changed_by | bigint | no | user |
| notes | text | no | catatan |

---

# 9. Relasi Utama yang Harus Diimplementasikan

## 9.1 Relasi WMS
- `parts` has_many `inventories`
- `parts` has_many `receipt_items`
- `warehouses` has_many `warehouse_areas`, `warehouse_zones`, `warehouse_locations`
- `packing_list_headers` has_many `packing_list_items`
- `receipts` has_many `receipt_items`
- `qc_inspections` has_many `qc_inspection_items`
- `putaways` has_many `putaway_items`
- `stock_adjustments` has_many `stock_adjustment_items`
- `cycle_counts` has_many `cycle_count_items`
- `stock_opnames` has_many `stock_opname_items`
- `kitting_orders` has_many `kitting_order_items`
- `issue_headers` has_many `issue_items`
- `production_returns` has_many `production_return_items`

## 9.2 Relasi Vehicle
- `vehicle_models` has_many `vehicle_variants`
- `vehicles` belongs_to `vehicle_model`, `vehicle_variant`, `vehicle_color`
- `yard_areas` has_many `yard_zones`, `yard_slots`
- `vehicles` has_many `vehicle_movements`
- `vehicles` has_many `vehicle_pdis`
- `vehicles` has_many `vehicle_damages`
- `vehicles` has_many `vehicle_hold_logs`
- `vehicles` has_many `vin_rfid_bindings`

## 9.3 Relasi Outbound & Finance
- `outbound_orders` has_many `outbound_order_items`
- `outbound_order_items` belongs_to `vehicle`
- `outbound_orders` belongs_to `dealer`, `carrier`, `destination`
- `carrier_invoice_headers` has_many `carrier_invoice_items`
- `carrier_invoice_items` belongs_to `vehicle`

---

# 10. Field Form per Menu

## 10.1 Form Part Master
Field:
- part_no
- part_name
- part_alias
- category
- uom
- packaging_type
- barcode
- lot_required
- serial_required
- shelf_life_days
- min_stock
- max_stock
- safety_stock
- active

Validation UI:
- part_no wajib
- part_name wajib
- uom wajib

---

## 10.2 Form Warehouse Location
Field:
- warehouse
- area
- zone
- code
- rack_no
- row_no
- level_no
- bin_type
- capacity_qty
- capacity_volume
- active

---

## 10.3 Form Packing List Import
Field:
- shipment_no
- packing_list_no
- packing_date
- source_system
- upload_file

System action:
- parse file
- validate case mark
- validate part_no
- validate duplicates
- import preview
- import commit

---

## 10.4 Form Receiving
Field header:
- warehouse
- receipt_type
- source_type
- source_ref_no
- supplier
- receipt_date

Field item:
- case_mark_no
- part_no
- expected_qty
- received_qty
- damaged_qty
- shortage_qty
- remarks

Scanner flow:
- scan case mark
- auto fetch packing list line
- confirm qty

---

## 10.5 Form QC Inspection
Field:
- receipt_no
- inspection_date
- result
- inspector

Item fields:
- receipt_item
- accepted_qty
- rejected_qty
- qc_status
- notes

---

## 10.6 Form Putaway
Field:
- putaway_no
- warehouse
- putaway_date

Item fields:
- receipt_item
- part
- case_mark_no
- destination_location
- putaway_qty

Scanner flow:
- scan case mark
- scan location
- confirm qty

---

## 10.7 Form Transfer
Field:
- transfer_type
- source_warehouse
- destination_warehouse
- transfer_date
- reason_code

Item fields:
- part
- case_mark_no
- lot_no
- source_location
- destination_location
- qty

---

## 10.8 Form Stock Adjustment
Field:
- warehouse
- adjustment_date
- reason_code
- remarks

Item fields:
- inventory
- system_qty
- actual_qty
- variance_qty
- notes

Rule:
- variance auto-calc
- perlu approval

---

## 10.9 Form Cycle Count
Field:
- warehouse
- scope_type
- scope_ref
- schedule_date
- count_date

Item fields:
- inventory
- system_qty
- count_qty
- variance_qty

---

## 10.10 Form Stock Opname
Field:
- warehouse
- start_date
- end_date
- freeze_scope

Item fields:
- inventory
- system_qty
- count_qty_1
- count_qty_2
- final_qty
- variance_qty

---

## 10.11 Form Kitting Order
Field:
- request_no
- production_line
- schedule_date
- kitting_type

Item fields:
- part
- required_qty
- picked_qty
- shortage_qty
- status

---

## 10.12 Form Issue to Production
Field:
- issue_date
- production_line
- issue_type
- reference_no

Item fields:
- part
- source_location
- case_mark_no
- lot_no
- qty

---

## 10.13 Form Production Return
Field:
- return_date
- production_line
- status

Item fields:
- part
- case_mark_no
- lot_no
- qty
- return_condition
- destination_location

---

## 10.14 Form Vehicle Model
Field:
- code
- name
- brand
- body_type
- active

---

## 10.15 Form Vehicle Import
Field:
- source_system
- import_file or sync_batch
- import_date

System action:
- validate VIN unique
- validate model/variant/color
- create import result log

---

## 10.16 Form VIN Verify & RFID Bind
Field:
- vin
- epc_code/tag_code
- bind_date

Rule:
- 1 active tag per VIN
- 1 active VIN per tag

---

## 10.17 Form Vehicle Inbound
Field:
- vehicle
- inbound_date
- inbound_source
- target_yard_area
- verified_by

---

## 10.18 Form Vehicle Positioning
Field:
- vehicle
- yard_slot
- positioned_at
- positioned_by

Rule:
- slot capacity check
- update current slot on vehicle

---

## 10.19 Form Vehicle Move
Field:
- vehicle
- source_slot
- destination_slot
- movement_reason
- moved_at
- remarks

Rule:
- destination slot must active
- destination slot capacity valid

---

## 10.20 Form PDI
Field:
- vehicle
- template
- checked_at
- checked_by
- washing_status
- result
- remarks

Item fields:
- checklist item
- result_value
- notes

---

## 10.21 Form Damage
Field:
- vehicle
- damage_type
- location_on_vehicle
- severity
- remarks
- upload_photos

---

## 10.22 Form Hold / Release
Field:
- vehicle
- hold_reason
- hold_status
- remarks

Release fields:
- released_by
- released_at

---

## 10.23 Form Outbound Order
Field:
- outbound_type
- source
- dealer
- carrier
- destination
- outbound_date
- sales_order_no

Item fields:
- vehicle
- VIN
- sequence_no
- pick_status

---

## 10.24 Form Actual Outbound
Field:
- outbound_order
- actual_outbound_date
- carrier
- gate_no
- confirmed_by
- remarks

Item fields:
- selected VINs

---

## 10.25 Form Supplier Delivery Update
Field:
- delivery_order
- carrier
- pickup_date
- receiving_date
- status
- final_submitted_flag
- uploads

---

## 10.26 Form Carrier Invoice
Field header:
- invoice_no
- carrier
- invoice_date
- tax_base_amount
- vat_amount
- withholding_amount
- total_amount

Item fields:
- vehicle
- outbound_order
- VIN
- dealer
- shipping_fee

---

# 11. Status Workflow

## 11.1 Receipt
- draft
- submitted
- qc_pending
- completed
- cancelled

## 11.2 QC
- draft
- submitted
- completed

## 11.3 Putaway
- draft
- in_progress
- completed
- cancelled

## 11.4 Transfer
- draft
- submitted
- completed
- cancelled

## 11.5 Stock Adjustment
- draft
- submitted
- approved
- rejected
- posted

## 11.6 Cycle Count
- scheduled
- in_progress
- submitted
- approved
- posted

## 11.7 Stock Opname
- draft
- frozen
- counting
- recount
- approved
- posted

## 11.8 Kitting
- draft
- released
- picking
- partial
- completed
- issued

## 11.9 Issue
- draft
- posted
- cancelled

## 11.10 Vehicle
- imported
- verified
- yard_in
- parked
- pdi
- hold
- repair
- ready
- assigned
- outbound
- gate_out

## 11.11 Outbound
- draft
- picking
- planned
- outbound
- completed
- cancelled

## 11.12 Carrier Invoice
- draft
- submitted
- processed
- paid
- completed
- rejected

---

# 12. Index & Constraint Minimum

## Unique
- users.email
- roles.code
- permissions(module_code, action_code)
- parts.part_no
- suppliers.code
- warehouses.code
- warehouse_locations(warehouse_id, code)
- vehicle_models.code
- vehicles.vin
- rfid_tags.epc_code
- yard_slots(yard_area_id, slot_code)
- carrier_invoice_headers.invoice_no

## Foreign keys wajib
- semua child -> parent
- delete restrict untuk transaksi penting
- soft delete lebih aman dibanding hard delete

---

# 13. Catatan Implementasi untuk AI Builder

## 13.1 Pattern model Rails
Contoh:
- `Receipt has_many :receipt_items`
- `ReceiptItem belongs_to :part`
- `Vehicle has_many :vehicle_movements`
- `OutboundOrder has_many :outbound_order_items`

## 13.2 Service objects yang wajib
- `PackingListImportService`
- `CreateReceiptService`
- `CompleteQcInspectionService`
- `PutawayExecutionService`
- `TransferInventoryService`
- `PostStockAdjustmentService`
- `PostIssueToProductionService`
- `PostProductionReturnService`
- `ImportVehiclesFromHyvisionService`
- `BindRfidToVehicleService`
- `AssignVehicleSlotService`
- `MoveVehicleService`
- `CompletePdiService`
- `CreateOutboundOrderService`
- `ConfirmActualOutboundService`
- `SubmitCarrierInvoiceService`
- `PushInvoiceStatusToFsscService`

## 13.3 Query objects yang wajib
- stock overview query
- stock movement query
- shortage monitor query
- yard occupancy query
- vehicle aging query
- outbound readiness query
- invoice status query

---

# 14. Prioritas Build

## Prioritas 1
- auth
- role
- master WMS
- warehouse structure
- parts
- packing list import
- receiving
- putaway
- inventory overview

## Prioritas 2
- transfer
- adjustment
- cycle count
- stock opname
- kitting
- issue
- return

## Prioritas 3
- vehicle master
- yard structure
- vehicle import
- RFID bind
- vehicle inbound
- positioning
- movement
- PDI

## Prioritas 4
- damage
- hold/release
- outbound
- actual outbound
- gate out
- BASTK

## Prioritas 5
- supplier tracking
- invoice
- FSSC status
- integration monitoring

---

# 15. Penutup

Dokumen ini adalah dasar yang cukup kuat untuk:
- generate database schema
- membuat migration
- membuat model relation
- membuat form CRUD
- membuat transaction service
- membuat UI list/add/edit/show
- menyusun approval flow
- menyusun integrasi

Setelah ini langkah terbaik adalah:
1. membuat **migrations Rails**
2. membuat **ERD visual**
3. membuat **field form detail per screen**
4. membuat **AI builder super prompt**
