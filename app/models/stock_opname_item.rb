# frozen_string_literal: true

class StockOpnameItem < ApplicationRecord
  belongs_to :stock_opname
  belongs_to :inventory
end
