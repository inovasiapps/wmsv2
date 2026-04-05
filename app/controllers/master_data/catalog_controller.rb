# frozen_string_literal: true

class MasterData::CatalogController < MasterData::BaseController
  before_action :authorize_catalog_resource!
  before_action :set_record, only: [:show, :edit, :update]
  helper_method :resource_class, :resource_name, :resource_label, :index_columns, :form_fields, :field_value, :field_collection,
                :collection_path, :new_resource_path, :edit_resource_path, :resource_path

  def index
    @page_title = "#{resource_label.pluralize} Master"
    @records = scoped_records
    render "master_data/catalog/index"
  end

  def show
    @page_title = "#{resource_label} Detail"
    render "master_data/catalog/show"
  end

  def new
    @page_title = "Add #{resource_label}"
    @record = resource_class.new(default_attributes)
    render "master_data/catalog/new"
  end

  def create
    @record = resource_class.new(permitted_attributes)
    @page_title = "Add #{resource_label}"

    if @record.save
      redirect_to resource_path(@record), notice: "#{resource_label} created successfully."
    else
      render "master_data/catalog/new", status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit #{resource_label}"
    render "master_data/catalog/edit"
  end

  def update
    @page_title = "Edit #{resource_label}"

    if @record.update(permitted_attributes)
      redirect_to resource_path(@record), notice: "#{resource_label} updated successfully."
    else
      render "master_data/catalog/edit", status: :unprocessable_entity
    end
  end

  private

  def scoped_records
    relation = resource_class.all
    relation = relation.current if relation.respond_to?(:current)
    relation = relation.ordered if relation.respond_to?(:ordered)
    relation
  end

  def set_record
    @record = if resource_class.respond_to?(:find_by_current_tenant_or_nil)
      resource_class.find_by_current_tenant_or_nil(params[:id])
    else
      resource_class.find(params[:id])
    end
  end

  def permitted_attributes
    params.require(resource_param_key).permit(*permitted_params)
  end

  def authorize_catalog_resource!
    authorize_module!(authorization_resource, action_name)
  end

  def resource_class
    self.class::RESOURCE_CLASS
  end

  def resource_param_key
    resource_class.model_name.param_key
  end

  def resource_name
    resource_class.model_name.singular
  end

  def resource_label
    self.class::RESOURCE_LABEL
  end

  def authorization_resource
    if self.class.const_defined?(:AUTHORIZATION_RESOURCE, false)
      self.class.const_get(:AUTHORIZATION_RESOURCE)
    else
      resource_class.model_name.plural
    end
  end

  def default_attributes
    attrs = if self.class.const_defined?(:DEFAULT_ATTRIBUTES, false)
      self.class.const_get(:DEFAULT_ATTRIBUTES)
    else
      {}
    end
    attrs.respond_to?(:call) ? instance_exec(&attrs) : attrs
  end

  def permitted_params
    self.class.const_get(:PERMITTED_PARAMS)
  end

  def index_columns
    self.class.const_get(:INDEX_COLUMNS)
  end

  def form_fields
    self.class.const_get(:FORM_FIELDS)
  end

  def field_value(record, column)
    return instance_exec(record, &column[:value]) if column[:value].respond_to?(:call)

    record.public_send(column[:key])
  end

  def field_collection(field)
    collection = field[:collection]
    collection.respond_to?(:call) ? instance_exec(&collection) : Array(collection)
  end

  def collection_path
    public_send("master_data_#{route_key}_path")
  end

  def new_resource_path
    public_send("new_master_data_#{singular_route_key}_path")
  end

  def edit_resource_path(record)
    public_send("edit_master_data_#{singular_route_key}_path", record)
  end

  def resource_path(record)
    public_send("master_data_#{singular_route_key}_path", record)
  end

  def route_key
    resource_class.model_name.route_key
  end

  def singular_route_key
    resource_class.model_name.singular_route_key
  end
end
