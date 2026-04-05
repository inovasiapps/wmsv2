class Settings::UsersController < Settings::BaseController
  before_action :check_access!, only: [:index, :show, :new, :create, :edit, :update, :destroy, :bulk_destroy]
  before_action :set_user, only: [:show, :edit, :update, :destroy]

  def index
    @users = User.includes(:roles, :tenant).order(:name, :email)
  end

  def show
  end

  def new
    @user = User.new(status: "active", active: true, role: "staff", user_type: "internal")
  end

  def create
    @user = User.new(user_params)

    if @user.save
      redirect_to settings_user_path(@user), notice: "User created."
    else
      flash.now[:alert] = @user.errors.full_messages.join(", ")
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to settings_user_path(@user), notice: "User updated."
    else
      flash.now[:alert] = @user.errors.full_messages.join(", ")
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @user.destroy
      redirect_to settings_users_path, notice: "User deleted."
    else
      redirect_to settings_users_path, alert: @user.errors.full_messages.join(", ")
    end
  end

  def bulk_destroy
    ids = Array(params[:user_ids]).map(&:to_i).uniq
    return redirect_to(settings_users_path, alert: "No users selected.") if ids.empty?

    users = User.where(id: ids)
    users = users.where.not(id: current_user.id)

    users.destroy_all
    redirect_to settings_users_path, notice: "Selected users deleted."
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    permitted = params.require(:user).permit(
      :name,
      :email,
      :phone,
      :employee_no,
      :role,
      :user_type,
      :status,
      :active,
      :password,
      :password_confirmation,
      role_ids: []
    )
    if permitted[:password].blank? && permitted[:password_confirmation].blank?
      permitted.delete(:password)
      permitted.delete(:password_confirmation)
    end
    permitted
  end
end
