class RoleAccess < ApplicationRecord
  ACTIONS = %w[index show create update destroy].freeze

  belongs_to :role

  validates :resource, presence: true
  validates :role_id, uniqueness: { scope: :resource }

  def allows?(action)
    return false unless ACTIONS.include?(action.to_s)

    public_send("can_#{action}")
  end
end
