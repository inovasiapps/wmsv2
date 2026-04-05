class MasterData::BaseController < ModuleBaseController
  private

  def current_master_tenant
    current_tenant
  end
end
