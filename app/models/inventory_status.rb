# frozen_string_literal: true

class InventoryStatus < ApplicationRecord
  has_many :receipt_items, dependent: :nullify
  has_many :inventories, dependent: :restrict_with_error

  validates :code, :name, presence: true
end
