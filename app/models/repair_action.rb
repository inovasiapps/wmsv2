# frozen_string_literal: true

class RepairAction < ApplicationRecord
  belongs_to :repair_request
  belongs_to :performed_by, class_name: "User", optional: true
end
