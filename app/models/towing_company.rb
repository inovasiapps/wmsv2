# frozen_string_literal: true

class TowingCompany < ApplicationRecord
  validates :code, :name, presence: true
end
