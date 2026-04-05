# frozen_string_literal: true

class KittingOrder < ApplicationRecord
  belongs_to :production_line
  belongs_to :requested_by, class_name: "User", optional: true
  belongs_to :approved_by, class_name: "User", optional: true
  has_many :kitting_order_items, dependent: :destroy
  has_many :picking_lists, dependent: :restrict_with_error
end
