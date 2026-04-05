# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"

# Dashboard dependencies
pin "apexcharts"
pin "jsvectormap"
pin "jquery"

# Dashboard modules
pin "dashboard_analytics", to: "builds/dashboard_analytics.js"
pin_all_from "app/javascript/maps", under: "maps"
pin_all_from "app/javascript/pages", under: "pages"
pin_all_from "app/javascript/shared", under: "shared"
