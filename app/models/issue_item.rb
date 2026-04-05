# frozen_string_literal: true

class IssueItem < ApplicationRecord
  belongs_to :issue_header
  belongs_to :part
  belongs_to :source_location, class_name: "WarehouseLocation"
  belongs_to :destination_line, class_name: "ProductionLine"
end
