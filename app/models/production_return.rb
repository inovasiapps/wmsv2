# frozen_string_literal: true

class ProductionReturn < ApplicationRecord
  belongs_to :production_line
  belongs_to :returned_by, class_name: "User", optional: true
  has_many :production_return_items, dependent: :destroy
end
