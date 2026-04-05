# frozen_string_literal: true

class Uom < ApplicationRecord
  self.table_name = "uoms"

  has_many :parts, dependent: :restrict_with_error

  validates :code, :name, presence: true
end
