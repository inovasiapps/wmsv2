# frozen_string_literal: true

class PackagingType < ApplicationRecord
  has_many :parts, dependent: :nullify

  validates :code, :name, presence: true
end
