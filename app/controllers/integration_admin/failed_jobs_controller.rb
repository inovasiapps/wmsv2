# frozen_string_literal: true

class IntegrationAdmin::FailedJobsController < IntegrationAdmin::RetryQueuesController
  RESOURCE_LABEL = "Failed Job"

  private

  def scoped_records
    resource_class.where(status: "failed").order(updated_at: :desc)
  end
end
