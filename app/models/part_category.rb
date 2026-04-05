# frozen_string_literal: true

class PartCategory < ApplicationRecord
  has_many :parts, dependent: :restrict_with_error

  before_validation :ensure_uuid, if: -> { respond_to?(:uuid) }
  before_validation :sync_active_and_status

  validates :code, :name, presence: true

  scope :ordered, -> { order(:code, :name) }

  def active?
    ActiveModel::Type::Boolean.new.cast(active)
  end

  def status
    return super if has_attribute?(:status)

    active? ? "active" : "inactive"
  end

  private

  def ensure_uuid
    self.uuid = SecureRandom.uuid if uuid.blank?
  end

  def sync_active_and_status
    self.active = true if active.nil?
    self.status = active? ? "active" : "inactive" if respond_to?(:status=)
  end
end
