class MasterData::RfidTagsController < MasterData::BaseController
  before_action -> { authorize_module!("rfid_tags", action_name) }
  before_action :set_rfid_tag, only: [:show, :edit, :update]

  def index
    @page_title = "Master RFID Tag"
    @rfid_tags = RfidTag.current.ordered
  end

  def show
    @page_title = "RFID Tag Detail"
  end

  def new
    @page_title = "Add RFID Tag"
    @rfid_tag = RfidTag.new(status: "available")
  end

  def create
    @page_title = "Add RFID Tag"
    @rfid_tag = RfidTag.new(rfid_tag_params)
    if @rfid_tag.save
      redirect_to master_data_rfid_tag_path(@rfid_tag), notice: "RFID tag created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit RFID Tag"
  end

  def update
    @page_title = "Edit RFID Tag"
    if @rfid_tag.update(rfid_tag_params)
      redirect_to master_data_rfid_tag_path(@rfid_tag), notice: "RFID tag updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_rfid_tag
    @rfid_tag = RfidTag.find_by_current_tenant(params[:id])
  end

  def rfid_tag_params
    params.require(:rfid_tag).permit(:epc_code, :tag_code, :tag_type, :status, :activated_at, :deactivated_at, :bound_at)
  end
end
