# frozen_string_literal: true

class IssueHeader < ApplicationRecord
  belongs_to :production_line
  belongs_to :issued_by, class_name: "User", optional: true
  has_many :issue_items, dependent: :destroy
end
