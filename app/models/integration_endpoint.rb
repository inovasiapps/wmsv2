# frozen_string_literal: true

class IntegrationEndpoint < ApplicationRecord
  has_many :integration_jobs, dependent: :destroy
end
