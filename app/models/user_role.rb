class UserRole < ApplicationRecord
  belongs_to :user
  belongs_to :role

  before_validation :set_default_active

  validates :active, inclusion: { in: [true, false] }, if: -> { self.class.column_names.include?("active") }
  validates :user_id, uniqueness: { scope: :role_id }

  private

  def set_default_active
    self.active = true if self.class.column_names.include?("active") && active.nil?
  end
end
