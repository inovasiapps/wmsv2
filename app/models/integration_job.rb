# frozen_string_literal: true

class IntegrationJob < ApplicationRecord
  belongs_to :integration_endpoint
  has_many :integration_logs, dependent: :destroy
end
