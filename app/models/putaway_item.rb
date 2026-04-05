# frozen_string_literal: true

class PutawayItem < ApplicationRecord
  belongs_to :putaway
  belongs_to :receipt_item
  belongs_to :part
  belongs_to :destination_location, class_name: "WarehouseLocation"
end
