# frozen_string_literal: true

class VinRfidBinding < ApplicationRecord
  belongs_to :vehicle
  belongs_to :rfid_tag
  belongs_to :bind_by, class_name: "User", optional: true
end
