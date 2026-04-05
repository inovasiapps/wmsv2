class RoleMenuAccess < ApplicationRecord
  belongs_to :role
  belongs_to :menu

  validates :role_id, uniqueness: { scope: :menu_id }
end
