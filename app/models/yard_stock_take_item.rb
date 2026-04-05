# frozen_string_literal: true

class YardStockTakeItem < ApplicationRecord
  belongs_to :yard_stock_take
  belongs_to :vehicle, optional: true
  belongs_to :expected_slot, class_name: "YardSlot", optional: true
  belongs_to :found_slot, class_name: "YardSlot", optional: true
end
