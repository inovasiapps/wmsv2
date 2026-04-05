# frozen_string_literal: true

class RfidTagLifecycleLog < ApplicationRecord
  belongs_to :rfid_tag
  belongs_to :action_by, class_name: "User", optional: true
end
