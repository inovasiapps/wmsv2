# frozen_string_literal: true

class Transfer < ApplicationRecord
  belongs_to :source_warehouse, class_name: "Warehouse"
  belongs_to :destination_warehouse, class_name: "Warehouse"
  belongs_to :reason_code, optional: true
  belongs_to :created_by, class_name: "User", optional: true
  has_many :transfer_items, dependent: :destroy
end
