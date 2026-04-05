# frozen_string_literal: true

class BastkBatch < ApplicationRecord
  belongs_to :outbound_order
  belongs_to :printed_by, class_name: "User", optional: true
  has_many :bastk_items, dependent: :destroy
end
