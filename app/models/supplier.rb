# frozen_string_literal: true

class Supplier < ApplicationRecord
  has_many :part_supplier_maps, dependent: :restrict_with_error
  has_many :parts, through: :part_supplier_maps
  has_many :kd_shipments, dependent: :nullify
  has_many :receipts, dependent: :nullify
  has_many :car_carriers, dependent: :nullify

  before_validation :ensure_uuid

  validates :uuid, presence: true, uniqueness: true
  validates :code, :name, :supplier_type, presence: true

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end
end
