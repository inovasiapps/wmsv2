# frozen_string_literal: true

class BastkItem < ApplicationRecord
  belongs_to :bastk_batch
  belongs_to :vehicle
end
