# frozen_string_literal: true

class IntegrationAdmin::MiddlewareLogsController < IntegrationAdmin::IntegrationLogsController
  RESOURCE_LABEL = "Middleware Log"

  private

  def scoped_records
    resource_class.order(logged_at: :desc)
  end
end
