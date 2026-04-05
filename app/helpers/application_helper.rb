module ApplicationHelper
  def available_locales_with_flags
    {
      en: { name: "English", flag: "us.svg" },
      id: { name: "Indonesia", flag: "id.svg" }
    }
  end

  def current_locale_name
    available_locales_with_flags[I18n.locale.to_sym]&.dig(:name) || "English"
  end

  def current_locale_flag
    available_locales_with_flags[I18n.locale.to_sym]&.dig(:flag) || "us.svg"
  end

  def locale_path(locale)
    url_for(locale: locale)
  end

  def user_display_name(user)
    return "User" unless user

    user.name.presence || user.email
  end

  def user_role_label(user)
    return "User" unless user

    user.role.to_s.titleize.presence || "User"
  end

  def user_initials(user)
    base = user_display_name(user).to_s
    initials = base.scan(/\b\w/).first(2).join.upcase
    initials.presence || "U"
  end

  def current_company
    Current.tenant || Tenant.default_company!
  end

  def current_company_name
    TenantSetting.company_profile.display_company_name.presence || "Company Name"
  end

  def current_company_code
    code = current_company&.code.to_s.strip
    return nil if code.blank? || code == Tenant::DEFAULT_CODE

    code
  end

  def current_company_timezone
    current_company&.timezone.presence || "Asia/Jakarta"
  end

  def page_title_section(subtitle = nil)
    return "Settings" if controller_path.start_with?("settings/")

    subtitle.presence || "Home"
  end
end
