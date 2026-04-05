# frozen_string_literal: true

class Part < ApplicationRecord
  belongs_to :part_category, optional: true
  belongs_to :uom, optional: true
  belongs_to :packaging_type, optional: true

  has_many :part_supplier_maps, dependent: :restrict_with_error
  has_many :suppliers, through: :part_supplier_maps
  has_many :packing_list_items, dependent: :restrict_with_error
  has_many :receipt_items, dependent: :restrict_with_error
  has_many :putaway_items, dependent: :restrict_with_error
  has_many :inventories, dependent: :restrict_with_error
  has_many :inventory_movements, dependent: :restrict_with_error
  has_many :transfer_items, dependent: :restrict_with_error
  has_many :kitting_order_items, dependent: :restrict_with_error
  has_many :picking_list_items, dependent: :restrict_with_error
  has_many :issue_items, dependent: :restrict_with_error
  has_many :production_return_items, dependent: :restrict_with_error
  has_many :cripple_products, dependent: :restrict_with_error
  has_many :shortages, dependent: :restrict_with_error
  has_many :part_trace_logs, dependent: :restrict_with_error

  before_validation :ensure_uuid

  validates :uuid, presence: true, uniqueness: true
  validates :part_no, :part_name, presence: true

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end
end
