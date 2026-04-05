class Menu < ApplicationRecord
  belongs_to :parent, class_name: "Menu", optional: true
  has_many :children, class_name: "Menu", foreign_key: :parent_id, dependent: :destroy
  has_many :role_menu_accesses, dependent: :destroy

  validates :name, presence: true, if: -> { self.class.column_names.include?("name") }

  scope :visible, lambda {
    if column_names.include?("is_visible")
      where(is_visible: true)
    else
      all
    end
  }
  scope :ordered, lambda {
    columns = column_names
    order_column = columns.include?("ord") ? :ord : (columns.include?("position") ? :position : nil)
    label_column = columns.include?("label") ? :label : (columns.include?("name") ? :name : nil)

    if order_column && label_column
      order(order_column, label_column)
    elsif order_column
      order(order_column)
    elsif label_column
      order(label_column)
    else
      all
    end
  }
  scope :roots, -> { where(parent_id: nil) }

  def permitted_for?(user)
    return false if self.class.column_names.include?("is_visible") && !is_visible?
    return false if self.class.column_names.include?("status") && status.to_i == 0
    return false if user.nil?

    menu_checked_for?(user)
  end

  def access_resource_key
    return resource if self.class.column_names.include?("resource") && resource.present?

    value = route_path.to_s
    return nil if value.blank?

    match = value.match(%r{^/(?:admin|settings)/([^/]+)})
    match && match[1]
  end

  def self.access_resources
    all.map(&:access_resource_key).compact.uniq.sort
  end

  def menu_checked_for?(user)
    return false if user.nil?

    menu_allowed = user.roles.joins(:role_menu_accesses)
                       .where(role_menu_accesses: { menu_id: id, visible: true })
                       .exists?
    return false unless menu_allowed
    return true if parent.nil?

    parent.menu_checked_for?(user)
  end

  def display_label
    if self.class.column_names.include?("label")
      label.presence
    elsif self.class.column_names.include?("name")
      name.presence
    end
  end

  def route_path
    if self.class.column_names.include?("route")
      route.presence
    elsif self.class.column_names.include?("path")
      path.presence
    end
  end
end
