  class YardZone < ApplicationRecord
  belongs_to :yard
  belongs_to :yard_area, optional: true

  has_many :yard_slots, dependent: :restrict_with_error
  has_many :yard_rules, foreign_key: :target_yard_zone_id, dependent: :nullify

  before_validation :sync_active_and_status

  validates :code, presence: true, length: { maximum: 40 }, uniqueness: { scope: :yard_id }
  validates :name, presence: true, length: { maximum: 120 }
  validates :active, inclusion: { in: [true, false] }

  scope :ordered, -> { includes(:yard).order("yards.name ASC", :name, :code) }

  def active?
    active
  end

  private

  def sync_active_and_status
    self.active = true if active.nil?
    self.status = active ? "active" : "inactive"
  end
end
