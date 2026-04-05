# frozen_string_literal: true

class QcInspectionItem < ApplicationRecord
  belongs_to :qc_inspection
  belongs_to :receipt_item
  belongs_to :qc_status
end
