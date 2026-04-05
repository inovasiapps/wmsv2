class Role < ApplicationRecord
  has_many :user_roles, dependent: :destroy
  has_many :users, through: :user_roles
  has_many :role_accesses, dependent: :destroy
  has_many :role_menu_accesses, dependent: :destroy

  before_validation :set_default_active
  validates :name, presence: true, uniqueness: true
  validates :code, presence: true, uniqueness: true, if: -> { self.class.column_names.include?("code") }
  validates :active, inclusion: { in: [true, false] }, if: -> { self.class.column_names.include?("active") }

  before_validation :set_code_from_name, if: -> { self.class.column_names.include?("code") }

  private

  def set_code_from_name
    return if code.present?
    return if name.blank?

    self.code = name.to_s.parameterize(separator: "_")
  end

  def set_default_active
    self.active = true if self.class.column_names.include?("active") && active.nil?
  end
end
