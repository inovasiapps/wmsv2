// Dashboard Analytics page loader
export default async function loadDashboardAnalytics() {
  // Check if dashboard-analytics elements exist on the page
  if (document.getElementById("total-orders-chart") || document.getElementById("sessions-overview-users")) {
    // Dynamic import to avoid loading when not needed
    await import("./dashboard-analytics.js")
  }
}
