# frozen_string_literal: true

class IntegrationLog < ApplicationRecord
  belongs_to :integration_job
end
