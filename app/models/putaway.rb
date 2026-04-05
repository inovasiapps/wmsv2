# frozen_string_literal: true

class Putaway < ApplicationRecord
  belongs_to :warehouse
  belongs_to :performed_by, class_name: "User", optional: true
  has_many :putaway_items, dependent: :destroy

  before_validation :ensure_uuid

  validates :uuid, presence: true, uniqueness: true
  validates :putaway_no, presence: true

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end
end
