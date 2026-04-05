# frozen_string_literal: true

class PickingListItem < ApplicationRecord
  belongs_to :picking_list
  belongs_to :part
  belongs_to :source_location, class_name: "WarehouseLocation"
end
