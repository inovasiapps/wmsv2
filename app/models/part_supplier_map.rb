# frozen_string_literal: true

class PartSupplierMap < ApplicationRecord
  belongs_to :part
  belongs_to :supplier
end
