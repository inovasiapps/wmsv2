# frozen_string_literal: true

class CrippleProduct < ApplicationRecord
  belongs_to :receipt_item, optional: true
  belongs_to :production_return_item, optional: true
  belongs_to :part
  belongs_to :reason_code
  belongs_to :recorded_by, class_name: "User", optional: true
end
