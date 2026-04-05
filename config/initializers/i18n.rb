Rails.application.configure do
  # Configure i18n
  config.i18n.default_locale = :en
  config.i18n.available_locales = [:en, :id]
  config.i18n.fallbacks = [:en]
  
  # Set the path to locale files
  config.i18n.load_path += Dir[Rails.root.join('config', 'locales', '**', '*.{rb,yml}')]
end
