class HomeController < ModuleBaseController
  def index
    redirect_to master_data_warehouses_path
  end
end
