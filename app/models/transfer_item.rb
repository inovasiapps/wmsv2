# frozen_string_literal: true

class TransferItem < ApplicationRecord
  belongs_to :transfer
  belongs_to :part
  belongs_to :source_location, class_name: "WarehouseLocation"
  belongs_to :destination_location, class_name: "WarehouseLocation"
end
