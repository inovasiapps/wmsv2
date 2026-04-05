# frozen_string_literal: true

class ApprovalLog < ApplicationRecord
  belongs_to :approval_flow, optional: true
  belongs_to :acted_by, class_name: "User", optional: true
end
