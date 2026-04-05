# frozen_string_literal: true

class KdShipment < ApplicationRecord
  belongs_to :supplier, optional: true
  belongs_to :created_by, class_name: "User", optional: true
  has_many :packing_list_headers, dependent: :restrict_with_error

  before_validation :ensure_uuid

  validates :uuid, presence: true, uniqueness: true
  validates :shipment_no, presence: true

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end
end
