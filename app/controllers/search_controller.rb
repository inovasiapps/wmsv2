# frozen_string_literal: true

class SearchController < ApplicationController
  before_action :authenticate_user!

  def menu_search
    query = params[:q].to_s.downcase.strip
    return render json: [] if query.blank?

    role_ids = current_user.roles.pluck(:id)
    visible_menu_ids = RoleMenuAccess.where(role_id: role_ids, visible: true).pluck(:menu_id)
    label_expression = Menu.column_names.include?("label") ? "COALESCE(label, name)" : "name"
    path_expression =
      if Menu.column_names.include?("route")
        "COALESCE(route, path, '')"
      else
        "COALESCE(path, '')"
      end

    menus = Menu.where(id: visible_menu_ids)
                .where("LOWER(#{label_expression}) LIKE :query OR LOWER(#{path_expression}) LIKE :query",
                       query: "%#{query}%")
                .ordered
                .limit(10)

    render json: menus.map { |menu|
      {
        id: menu.id,
        name: menu.display_label || menu.name,
        path: menu.route_path,
        icon: menu.icon
      }
    }
  end
end
