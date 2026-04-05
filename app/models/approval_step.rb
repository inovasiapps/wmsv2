# frozen_string_literal: true

class ApprovalStep < ApplicationRecord
  belongs_to :approval_flow
end
