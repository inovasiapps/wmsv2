# frozen_string_literal: true

class VehicleHandover < ApplicationRecord
  belongs_to :vehicle
  belongs_to :source_line, class_name: "ProductionLine", optional: true
  belongs_to :target_yard_area, class_name: "YardArea", optional: true
  belongs_to :received_by, class_name: "User", optional: true
end
