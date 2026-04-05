# frozen_string_literal: true

class YardStockTake < ApplicationRecord
  belongs_to :yard_area
  belongs_to :created_by, class_name: "User", optional: true
  has_many :yard_stock_take_items, dependent: :destroy
end
