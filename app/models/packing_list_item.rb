# frozen_string_literal: true

class PackingListItem < ApplicationRecord
  belongs_to :packing_list_header
  belongs_to :part, optional: true
  belongs_to :expected_warehouse, class_name: "Warehouse", optional: true
  has_many :receipt_items, dependent: :restrict_with_error

  validates :case_mark_no, :part_no, presence: true
end
