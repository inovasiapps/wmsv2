# frozen_string_literal: true

class StockAdjustment < ApplicationRecord
  belongs_to :warehouse
  belongs_to :reason_code
  belongs_to :requested_by, class_name: "User"
  belongs_to :approved_by, class_name: "User", optional: true
  has_many :stock_adjustment_items, dependent: :destroy
end
