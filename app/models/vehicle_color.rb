# frozen_string_literal: true

class VehicleColor < ApplicationRecord
  include TenantScoped

  belongs_to :tenant
  has_many :vehicles, dependent: :restrict_with_error

  validates :code, :name, presence: true
  validates :code, uniqueness: { scope: :tenant_id }

  scope :ordered, -> { order(:code, :name) }

  def active?
    active
  end
end
