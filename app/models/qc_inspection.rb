# frozen_string_literal: true

class QcInspection < ApplicationRecord
  belongs_to :receipt
  belongs_to :inspector, class_name: "User"
  has_many :qc_inspection_items, dependent: :destroy

  before_validation :ensure_uuid

  validates :uuid, presence: true, uniqueness: true
  validates :qc_no, presence: true

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end
end
