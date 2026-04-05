Rails.application.routes.draw do
  scope "(:locale)", locale: /en|id|in/ do
    devise_for :users,
               controllers: {
                 sessions: "devise/sessions",
                 passwords: "devise/passwords",
                 registrations: "users/registrations"
               }

    get "search/menu", to: "search#menu_search"

    get "up" => "rails/health#show", as: :rails_health_check

    get "home", to: "home#index", as: :home

    namespace :wms_kd, path: "wms-kd" do
      resources :shipments, controller: "shipments", path: "shipment-packing/shipment-intake", except: [ :destroy ]
      resources :packing_lists, controller: "packing_lists", path: "shipment-packing/packing-list-import", except: [ :destroy ]
      resources :packing_list_validations, path: "shipment-packing/packing-list-validation", except: [ :destroy ]
      resources :receipts, path: "inbound/receiving", except: [ :destroy ]
      resources :qc_inspections, path: "inbound/qc-check", except: [ :destroy ]
      resources :putaways, path: "inbound/putaway", except: [ :destroy ]
      get "inbound/unpacking", to: "unpacking#show", as: :unpacking
      get "inventory/stock-overview", to: "operations#stock_overview", as: :stock_overview
      get "inventory/stock-movement", to: "operations#stock_movement", as: :stock_movement
      resources :transfers, path: "inventory/transfer", except: [ :destroy ]
      resources :stock_adjustments, path: "inventory/stock-adjustment", except: [ :destroy ]
      resources :shortages, path: "inventory/shortage-monitor", except: [ :destroy ]
      resources :part_trace_logs, path: "inventory/traceability", except: [ :destroy ]
      resources :cycle_counts, path: "inventory-control/cycle-count", except: [ :destroy ]
      resources :stock_opnames, path: "inventory-control/stock-opname", except: [ :destroy ]
      resources :kitting_orders, path: "production-supply/kitting-orders", except: [ :destroy ]
      resources :picking_lists, path: "production-supply/picking-lists", except: [ :destroy ]
      resources :issue_headers, path: "production-supply/issue-to-production", except: [ :destroy ]
      resources :production_returns, path: "production-supply/production-returns", except: [ :destroy ]
      get "reports/center", to: "reports#center", as: :reports_center
      get "reports/receiving-report", to: "reports#receiving_report", as: :receiving_report
      get "reports/putaway-report", to: "reports#putaway_report", as: :putaway_report
      get "reports/stock-by-location", to: "reports#stock_by_location", as: :stock_by_location_report
      get "reports/stock-movement-report", to: "reports#stock_movement_report", as: :stock_movement_report
      get "reports/stock-aging", to: "reports#stock_aging", as: :stock_aging_report
      get "reports/cycle-count-variance", to: "reports#cycle_count_variance", as: :cycle_count_variance_report
      get "reports/stock-take-variance", to: "reports#stock_take_variance", as: :stock_take_variance_report
    end

    namespace :vehicle_yard, path: "vehicle-yard" do
      resources :vehicle_imports, path: "vehicle-inbound/import-vin", except: [ :destroy ]
      resources :vehicle_handovers, path: "vehicle-inbound/vehicle-handover", except: [ :destroy ]
      resources :vin_rfid_bindings, path: "vehicle-inbound/vin-verification-rfid-binding", except: [ :destroy ]
      resources :vehicle_positionings, path: "yard-operations/vehicle-positioning", except: [ :destroy ]
      resources :vehicle_movements, path: "yard-operations/move-vehicle", except: [ :destroy ]
      resources :yard_stock_takes, path: "yard-operations/yard-stock-take", except: [ :destroy ]
      resources :outbound_requests, path: "outbound/outbound-requests", except: [ :destroy ]
      resources :outbound_orders, path: "outbound/outbound-orders", except: [ :destroy ]
      resources :delivery_orders, path: "outbound/delivery-orders", except: [ :destroy ]
      resources :actual_outbounds, path: "outbound/actual-outbound", except: [ :destroy ]
      resources :gate_outs, path: "outbound/gate-out", except: [ :destroy ]
      resources :bastk_batches, path: "outbound/bastk", except: [ :destroy ]
      resources :vehicle_pdis, path: "inspection/pdi-inspection", except: [ :destroy ]
      resources :vehicle_damages, path: "inspection/damage-record", except: [ :destroy ]
      resources :vehicle_hold_logs, path: "inspection/hold-vehicle", except: [ :destroy ]
      resources :repair_requests, path: "inspection/repair-request", except: [ :destroy ]
      get "reports/center", to: "reports#center", as: :reports_center
      get "reports/vehicle-inbound-report", to: "reports#vehicle_inbound_report", as: :vehicle_inbound_report
      get "reports/yard-occupancy-report", to: "reports#yard_occupancy_report", as: :yard_occupancy_report
      get "reports/vehicle-aging-report", to: "reports#vehicle_aging_report", as: :vehicle_aging_report
      get "reports/outbound-history-per-vin", to: "reports#outbound_history_per_vin", as: :outbound_history_per_vin_report
    end

    namespace :supplier_portal, path: "supplier-portal" do
      resources :supplier_delivery_updates, path: "delivery-tracking", except: [ :destroy ]
      resources :supplier_delivery_photos, path: "delivery-photos", except: [ :destroy ]
      resources :carrier_confirmations, path: "carrier-confirmations", except: [ :destroy ]
      resources :carrier_invoice_headers, path: "invoice-submission", except: [ :destroy ]
      resources :oem_invoice_status_logs, path: "invoice-status", except: [ :destroy ]
      resources :fssc_status_syncs, path: "fssc-sync-status", except: [ :destroy ]
    end

    namespace :integration_admin, path: "integration-admin" do
      resources :integration_endpoints, path: "integration-monitor/integration-endpoints", except: [ :destroy ]
      resources :integration_jobs, path: "integration-monitor/integration-jobs", except: [ :destroy ]
      resources :integration_logs, path: "integration-monitor/integration-logs", except: [ :destroy ]
      resources :retry_queues, path: "queue-retry-center/retry-queues", except: [ :destroy ]
      resources :failed_jobs, path: "queue-retry-center/failed-jobs", except: [ :destroy ]
      resources :rfid_reader_events, path: "rfid-events/rfid-reader-events", except: [ :destroy ]
      resources :rfid_handheld_events, path: "rfid-events/rfid-handheld-events", except: [ :destroy ]
      resources :rfid_tag_lifecycle_logs, path: "rfid-events/rfid-tag-lifecycle", except: [ :destroy ]
      resources :api_request_logs, path: "api-logs/api-request-logs", except: [ :destroy ]
      resources :middleware_logs, path: "api-logs/middleware-logs", except: [ :destroy ]
      resources :approval_flows, path: "approval-matrix", except: [ :destroy ]
      resources :number_sequences, path: "numbering-rules", except: [ :destroy ]
      resources :audit_logs, path: "audit-trail", except: [ :destroy ]
    end

    get "vehicle-yard/yard-operations/yard-layout", to: "vehicle_yard/yard_layouts#show", as: :vehicle_yard_yard_layout

    namespace :wms, path: "wms" do
      resources :master_data, only: [ :index ], path: "master_data"
    end

    namespace :master_data, path: "master-data" do
      resources :part_categories, except: [ :destroy ], path: "part-categories"
      resources :uoms, except: [ :destroy ]
      resources :suppliers, except: [ :destroy ]
      resources :packaging_types, except: [ :destroy ], path: "packaging-types"
      resources :parts, except: [ :destroy ]
      resources :part_supplier_maps, except: [ :destroy ], path: "part-supplier-maps"
      resources :warehouses, except: [ :destroy ]
      resources :warehouse_areas, except: [ :destroy ], path: "warehouse-areas"
      resources :warehouse_zones, except: [ :destroy ], path: "warehouse-zones"
      resources :warehouse_locations, except: [ :destroy ], path: "warehouse-locations"
      resources :inventory_statuses, except: [ :destroy ], path: "inventory-statuses"
      resources :qc_statuses, except: [ :destroy ], path: "qc-statuses"
      resources :production_lines, except: [ :destroy ], path: "production-lines"
      resources :reason_codes, except: [ :destroy ], path: "reason-codes"
      resources :storage_locations, except: [ :destroy ], path: "storage-locations"
      resources :yards, except: [ :destroy ]
      resources :yard_areas, except: [ :destroy ], path: "yard-areas"
      resources :yard_zones, except: [ :destroy ], path: "yard-zones"
      resources :yard_slots, except: [ :destroy ], path: "yard-slots"
      resources :yard_rules, except: [ :destroy ], path: "yard-rules"
      resources :vehicle_models, except: [ :destroy ], path: "vehicle-models"
      resources :vehicle_variants, except: [ :destroy ], path: "vehicle-variants"
      resources :vehicle_colors, except: [ :destroy ], path: "vehicle-colors"
      resources :vehicle_statuses, except: [ :destroy ], path: "vehicle-statuses"
      resources :hold_reasons, except: [ :destroy ], path: "hold-reasons"
      resources :damage_types, except: [ :destroy ], path: "damage-types"
      resources :inspection_templates, except: [ :destroy ], path: "inspection-templates"
      resources :inspection_template_items, except: [ :destroy ], path: "inspection-template-items"
      resources :dealers, except: [ :destroy ]
      resources :car_carriers, except: [ :destroy ], path: "car-carriers"
      resources :carriers, except: [ :destroy ]
      resources :towing_companies, except: [ :destroy ], path: "towing-companies"
      resources :destinations, except: [ :destroy ]
      resources :rfid_tags, except: [ :destroy ], path: "rfid-tags"
    end

    namespace :settings do
      resources :users do
        delete :bulk_destroy, on: :collection
      end

      resources :roles do
        delete :bulk_destroy, on: :collection
      end

      resources :menus do
        delete :bulk_destroy, on: :collection
      end
    end

    scope :admin do
      get "", to: redirect { |params, _req| "/#{params[:locale] || I18n.default_locale}" }
      get "dashboard", to: redirect { |params, _req| "/#{params[:locale] || I18n.default_locale}" }
      get "users", to: redirect { |params, _req| "/#{params[:locale] || I18n.default_locale}/settings/users" }
      get "roles", to: redirect { |params, _req| "/#{params[:locale] || I18n.default_locale}/settings/roles" }
      get "menus", to: redirect { |params, _req| "/#{params[:locale] || I18n.default_locale}/settings/menus" }
    end

    authenticated :user do
      root to: "home#index", as: :authenticated_root
    end

    unauthenticated do
      root to: redirect("/#{I18n.default_locale}/users/sign_in")
    end
  end
end
