module NavigationHelper
  def render_sidebar
    menus = Menu.roots.ordered.includes(children: { children: :children })
    render_menu_tree(menus, current_user)
  end
end
