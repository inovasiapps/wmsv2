# frozen_string_literal: true

class ReceiptItem < ApplicationRecord
  belongs_to :receipt
  belongs_to :packing_list_item, optional: true
  belongs_to :part
  belongs_to :qc_status, optional: true
  belongs_to :inventory_status, optional: true
  has_many :qc_inspection_items, dependent: :restrict_with_error
  has_many :putaway_items, dependent: :restrict_with_error
  has_many :cripple_products, dependent: :nullify

  validates :case_mark_no, presence: true
end
