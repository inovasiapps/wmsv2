// Entry for dashboard analytics - used with esbuild (jsbundling-rails)
import $ from "jquery";
window.$ = window.jQuery = $;

import ApexCharts from "apexcharts";
window.ApexCharts = ApexCharts;

import jsVectorMap from "jsvectormap";
window.jsVectorMap = jsVectorMap;

import * as bootstrap from "bootstrap";
window.bootstrap = bootstrap;

import TomSelect from "tom-select";
import "tom-select/dist/css/tom-select.bootstrap5.css";
window.TomSelect = TomSelect;

// SimpleBar (custom scrollbars used in sidenav)
import SimpleBar from "simplebar";
window.SimpleBar = SimpleBar;
import "simplebar/dist/simplebar.css";

// Load legacy app.js which contains CustomApexChart and other utilities
import "../assets/js/app.js";

// Load legacy scripts from /public by importing map files (they register maps via side effects)
import "./maps/world-merc.js";
import "./maps/world.js";
import "./pages/custom-table";

// Toast and Alert Notifications (reusable functions)
import "./shared/notifications";

// Import and call the dashboard analytics loader
import loadDashboardAnalytics from "../assets/js/pages/dashboard-analytics-loader.js";

document.addEventListener("DOMContentLoaded", () => {
  loadDashboardAnalytics();
});
