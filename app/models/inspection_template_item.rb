# frozen_string_literal: true

class InspectionTemplateItem < ApplicationRecord
  belongs_to :inspection_template
  has_many :vehicle_pdi_items, dependent: :restrict_with_error

  validates :item_name, :item_type, presence: true
end
