# frozen_string_literal: true

class ProductionLine < ApplicationRecord
  has_many :kitting_orders, dependent: :restrict_with_error
  has_many :issue_headers, dependent: :restrict_with_error
  has_many :production_returns, dependent: :restrict_with_error
  has_many :vehicle_imports, foreign_key: :imported_by_id, dependent: :nullify
  has_many :vehicle_handovers, foreign_key: :source_line_id, dependent: :nullify
  has_many :vehicles, foreign_key: :source_line_id, dependent: :nullify

  validates :code, :name, presence: true
end
