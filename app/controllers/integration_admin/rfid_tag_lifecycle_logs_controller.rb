# frozen_string_literal: true

class IntegrationAdmin::RfidTagLifecycleLogsController < Transactions::CatalogController
  RESOURCE_CLASS = RfidTagLifecycleLog
  RESOURCE_LABEL = "RFID Tag Lifecycle"
  PAGE_SUBTITLE = "Integration & Admin / RFID Events"
  PERMITTED_PARAMS = %i[rfid_tag_id action_type action_at action_by_id note].freeze
  INDEX_COLUMNS = [
    { label: "RFID Tag", value: ->(record) { record.rfid_tag&.tag_code || record.rfid_tag&.epc_code || "-" } },
    { label: "Action", key: :action_type },
    { label: "Action At", value: ->(record) { record.action_at&.strftime("%d %b %Y %H:%M") || "-" } },
    { label: "Action By", value: ->(record) { record.action_by&.email || "-" } }
  ].freeze
  FORM_FIELDS = [
    { key: :rfid_tag_id, label: "RFID Tag", type: :select, collection: -> { RfidTag.order(:tag_code).pluck(Arel.sql("COALESCE(tag_code, epc_code)"), :id) }, prompt: "Select RFID tag" },
    { key: :action_type, type: :select, collection: [["Activate", "activate"], ["Bind", "bind"], ["Unbind", "unbind"], ["Deactivate", "deactivate"]], prompt: "Select action" },
    { key: :action_at, type: :datetime_local },
    { key: :action_by_id, label: "Action By", type: :select, collection: -> { User.order(:email).pluck(:email, :id) }, prompt: "Select user" },
    { key: :note, type: :textarea }
  ].freeze
  DEFAULT_ATTRIBUTES = lambda { { action_at: Time.current } }
end
