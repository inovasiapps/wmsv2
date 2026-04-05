# frozen_string_literal: true

class Receipt < ApplicationRecord
  belongs_to :warehouse
  belongs_to :supplier, optional: true
  belongs_to :received_by, class_name: "User", optional: true
  belongs_to :submitted_by, class_name: "User", optional: true
  has_many :receipt_items, dependent: :destroy
  has_many :qc_inspections, dependent: :restrict_with_error

  before_validation :ensure_uuid

  validates :uuid, presence: true, uniqueness: true
  validates :receipt_no, presence: true

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end
end
