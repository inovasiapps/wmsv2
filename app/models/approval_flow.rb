# frozen_string_literal: true

class ApprovalFlow < ApplicationRecord
  has_many :approval_steps, dependent: :destroy
  has_many :approval_logs, dependent: :nullify
end
