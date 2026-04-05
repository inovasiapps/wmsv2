class Settings::MenusController < Settings::BaseController
  before_action :check_access!, only: [:index, :show, :new, :create, :edit, :update, :destroy, :bulk_destroy]
  before_action :set_menu, only: [:show, :edit, :update, :destroy]

  def index
    @menus = Menu.ordered
  end

  def show
  end

  def new
    @menu = Menu.new
    @parents = Menu.ordered
  end

  def create
    @menu = Menu.new(menu_params)
    if @menu.save
      redirect_to settings_menu_path(@menu), notice: "Menu created."
    else
      @parents = Menu.ordered
      flash.now[:alert] = @menu.errors.full_messages.join(", ")
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @parents = Menu.where.not(id: @menu.id).ordered
  end

  def update
    if @menu.update(menu_params)
      redirect_to settings_menu_path(@menu), notice: "Menu updated."
    else
      @parents = Menu.where.not(id: @menu.id).ordered
      flash.now[:alert] = @menu.errors.full_messages.join(", ")
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @menu.destroy
      redirect_to settings_menus_path, notice: "Menu deleted."
    else
      redirect_to settings_menus_path, alert: @menu.errors.full_messages.join(", ")
    end
  end

  def bulk_destroy
    ids = Array(params[:menu_ids]).map(&:to_i).uniq
    if ids.empty?
      redirect_to settings_menus_path, alert: "No menus selected."
      return
    end

    menus = Menu.where(id: ids)
    if menus.destroy_all
      redirect_to settings_menus_path, notice: "Selected menus deleted."
    else
      redirect_to settings_menus_path, alert: "Failed to delete some menus."
    end
  end

  private

  def set_menu
    @menu = Menu.find(params[:id])
  end

  def menu_params
    params.require(:menu).permit(:name, :label, :path, :route, :icon, :parent_id, :position, :ord, :status, :is_visible)
  end
end
