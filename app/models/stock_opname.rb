# frozen_string_literal: true

class StockOpname < ApplicationRecord
  belongs_to :warehouse
  belongs_to :created_by, class_name: "User"
  belongs_to :approved_by, class_name: "User", optional: true
  has_many :stock_opname_items, dependent: :destroy
end
