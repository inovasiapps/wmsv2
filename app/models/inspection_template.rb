# frozen_string_literal: true

class InspectionTemplate < ApplicationRecord
  has_many :inspection_template_items, dependent: :destroy
  has_many :vehicle_pdis, dependent: :restrict_with_error

  validates :code, :name, :inspection_type, presence: true
end
