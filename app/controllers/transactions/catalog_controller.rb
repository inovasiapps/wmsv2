# frozen_string_literal: true

class Transactions::CatalogController < ModuleBaseController
  before_action :authorize_catalog_resource!
  before_action :set_record, only: %i[show edit update]
  helper_method :resource_class, :resource_label, :page_subtitle, :index_columns, :form_fields, :field_value, :field_collection,
                :collection_path, :new_resource_path, :edit_resource_path, :resource_path

  def index
    @page_title = "#{resource_label.pluralize} Transactions"
    @records = scoped_records
    render "transactions/catalog/index"
  end

  def show
    @page_title = "#{resource_label} Detail"
    render "transactions/catalog/show"
  end

  def new
    @page_title = "Add #{resource_label}"
    @record = resource_class.new(default_attributes)
    render "transactions/catalog/new"
  end

  def create
    @record = resource_class.new(normalized_attributes(permitted_attributes))
    @page_title = "Add #{resource_label}"

    if @record.save
      redirect_to resource_path(@record), notice: "#{resource_label} created successfully."
    else
      render "transactions/catalog/new", status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Edit #{resource_label}"
    render "transactions/catalog/edit"
  end

  def update
    @page_title = "Edit #{resource_label}"

    if @record.update(normalized_attributes(permitted_attributes))
      redirect_to resource_path(@record), notice: "#{resource_label} updated successfully."
    else
      render "transactions/catalog/edit", status: :unprocessable_entity
    end
  end

  private

  def scoped_records
    resource_class.order(created_at: :desc)
  end

  def set_record
    @record = resource_class.find(params[:id])
  end

  def permitted_attributes
    params.require(resource_param_key).permit(*permitted_params)
  end

  def normalized_attributes(attributes)
    if self.class.const_defined?(:ATTRIBUTE_NORMALIZER, false)
      instance_exec(attributes.to_h.symbolize_keys, &self.class.const_get(:ATTRIBUTE_NORMALIZER))
    else
      attributes
    end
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

  def resource_label
    self.class::RESOURCE_LABEL
  end

  def page_subtitle
    self.class::PAGE_SUBTITLE
  end

  def authorization_resource
    if self.class.const_defined?(:AUTHORIZATION_RESOURCE, false)
      self.class.const_get(:AUTHORIZATION_RESOURCE)
    else
      controller_name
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

  def field_value(record, field)
    return instance_exec(record, &field[:value]) if field[:value].respond_to?(:call)

    record.public_send(field[:key])
  end

  def field_collection(field)
    collection = field[:collection]
    collection.respond_to?(:call) ? instance_exec(&collection) : Array(collection)
  end

  def collection_path
    public_send("#{route_scope_prefix}_#{controller_name}_path")
  end

  def new_resource_path
    public_send("new_#{route_scope_prefix}_#{controller_name.singularize}_path")
  end

  def edit_resource_path(record)
    public_send("edit_#{route_scope_prefix}_#{controller_name.singularize}_path", record)
  end

  def resource_path(record)
    public_send("#{route_scope_prefix}_#{controller_name.singularize}_path", record)
  end

  def route_scope_prefix
    controller_path.split("/").first
  end
end
