# frozen_string_literal: true

class StockAdjustmentItem < ApplicationRecord
  belongs_to :stock_adjustment
  belongs_to :inventory
end
