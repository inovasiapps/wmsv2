# frozen_string_literal: true

class NumberSequence < ApplicationRecord
  validates :module_code, :prefix, presence: true
end
