# frozen_string_literal: true

class QcStatus < ApplicationRecord
  has_many :receipt_items, dependent: :nullify
  has_many :qc_inspection_items, dependent: :restrict_with_error

  validates :code, :name, presence: true
end
