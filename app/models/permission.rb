# frozen_string_literal: true

class Permission < ApplicationRecord
  has_many :role_permissions, dependent: :destroy
  has_many :roles, through: :role_permissions

  validates :module_code, :action_code, :name, presence: true
  validates :action_code, uniqueness: { scope: :module_code }
end
