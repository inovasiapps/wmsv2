module MenuHelper
  def render_menu_tree(menus, user)
    rendered = menus.map { |menu| render_menu_node(menu, user) }.compact
    return safe_join(rendered) if rendered.any?

    fallback_admin_menu(user)
  end

  private

  def render_menu_node(menu, user)
    children = menu.children.ordered
    rendered_children = children.map { |child| render_menu_node(child, user) }.compact

    return nil unless menu.permitted_for?(user) || rendered_children.any?

    label = translated_menu_label(menu)
    path = menu.route_path
    expanded = menu_branch_active?(menu)

    if rendered_children.any?
      submenu_id = "menu-#{menu.id}"
      content_tag(:li, class: "side-nav-item") do
        link = link_to("##{submenu_id}", class: "side-nav-link#{' active' if expanded}",
                       data: { bs_toggle: "collapse", bs_target: "##{submenu_id}", turbo: false },
                       aria: { controls: submenu_id, expanded: expanded.to_s }) do
          safe_join([
            menu_icon_span(menu),
            content_tag(:span, label, class: "menu-text"),
            content_tag(:span, "", class: "menu-arrow")
          ])
        end

        submenu = content_tag(:div, class: "collapse#{' show' if expanded}", id: submenu_id) do
          content_tag(:ul, safe_join(rendered_children), class: "sub-menu")
        end

        safe_join([link, submenu])
      end
    else
      content_tag(:li, class: "side-nav-item") do
        normalized = normalize_menu_path(path)
        if normalized
          link_to(normalized, class: "side-nav-link#{' active' if menu_current_page?(menu)}", data: { turbo: true }) do
            safe_join([
              menu_icon_span(menu),
              content_tag(:span, label, class: "menu-text")
            ])
          end
        else
          content_tag(:span, class: "side-nav-link disabled") do
            safe_join([
              menu_icon_span(menu),
              content_tag(:span, label, class: "menu-text")
            ])
          end
        end
      end
    end
  end

  def menu_icon_span(menu)
    return "".html_safe if menu.icon.blank?

    content_tag(:span, class: "menu-icon") do
      content_tag(:i, "", class: menu.icon)
    end
  end

  def normalize_menu_path(path)
    return nil if path.blank?

    value = path.to_s.strip
    return nil if value.empty? || value.start_with?("#") || value.downcase.start_with?("javascript:")
    return value if value.start_with?("http://", "https://")

    "/#{I18n.locale}#{value}"
  end

  def translated_menu_label(menu)
    key = menu_translation_key(menu)
    return I18n.t(key, default: menu.display_label || menu.name) if key

    menu.display_label || menu.name
  end

  def menu_branch_active?(menu)
    menu_current_page?(menu) || menu.children.ordered.any? { |child| menu_branch_active?(child) }
  end

  def menu_current_page?(menu)
    normalized = normalize_menu_path(menu.route_path)
    normalized.present? && current_page?(normalized)
  end

  def menu_translation_key(menu)
    path = menu.route_path.to_s

    return "admin.users.title" if path.include?("/settings/users") || path.include?("/admin/users")
    return "admin.roles.title" if path.include?("/settings/roles") || path.include?("/admin/roles")
    return "admin.menus.title" if path.include?("/settings/menus") || path.include?("/admin/menus")
    nil
  end

  def fallback_admin_menu(user)
    items = []

    items << fallback_menu_link("/settings/users", "ti ti-users", I18n.t("admin.users.title")) if user&.can_access?("users", "index")
    items << fallback_menu_link("/settings/roles", "ti ti-shield-lock", I18n.t("admin.roles.title")) if user&.can_access?("roles", "index")
    items << fallback_menu_link("/settings/menus", "ti ti-list", I18n.t("admin.menus.title")) if user&.can_access?("menus", "index")
    return "".html_safe if items.empty?

    safe_join([
      content_tag(:li, class: "side-nav-item") do
        content_tag(:span, class: "side-nav-link disabled") do
          safe_join([
            content_tag(:span, class: "menu-icon") { content_tag(:i, "", class: "ti ti-settings") },
            content_tag(:span, "Settings", class: "menu-text")
          ])
        end
      end,
      *items
    ])
  end

  def fallback_menu_link(path, icon, label)
    content_tag(:li, class: "side-nav-item") do
      link_to("/#{I18n.locale}#{path}", class: "side-nav-link", data: { turbo: true }) do
        safe_join([
          content_tag(:span, class: "menu-icon") { content_tag(:i, "", class: icon) },
          content_tag(:span, label, class: "menu-text")
        ])
      end
    end
  end
end
