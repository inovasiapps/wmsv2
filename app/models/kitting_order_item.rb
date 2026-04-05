# frozen_string_literal: true

class KittingOrderItem < ApplicationRecord
  belongs_to :kitting_order
  belongs_to :part
end
