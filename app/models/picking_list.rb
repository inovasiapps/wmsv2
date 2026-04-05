# frozen_string_literal: true

class PickingList < ApplicationRecord
  belongs_to :kitting_order, optional: true
  belongs_to :warehouse
  belongs_to :created_by, class_name: "User", optional: true
  has_many :picking_list_items, dependent: :destroy
end
