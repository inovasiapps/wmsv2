# frozen_string_literal: true

class FsscStatusJob < ApplicationRecord
  belongs_to :carrier_invoice_header
end
