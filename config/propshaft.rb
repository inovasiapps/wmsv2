# Configure Propshaft to include esbuild outputs
# This allows jsbundling-rails outputs to be served by the asset pipeline

if Propshaft.service
  Propshaft.service.instance_variable_get(:@paths) << "app/assets/builds"
  Propshaft.service.instance_variable_get(:@paths) << "app/assets/js"
  Propshaft.service.instance_variable_get(:@paths) << "app/assets/stylesheets"
  Propshaft.service.instance_variable_get(:@paths) << "app/assets/plugins"
end
