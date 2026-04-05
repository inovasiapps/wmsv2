# frozen_string_literal: true

require "test_helper"

class ApiNotificationsTest < ActionDispatch::IntegrationTest
  setup do
    @tenant = Tenant.create!(name: "Notif Tenant", code: "TEST_NOTIF", timezone: "Asia/Jakarta", status: "active")
    @outlet = @tenant.outlets.create!(name: "Main Outlet", code: "MAIN")
    @user = User.create!(
      tenant: @tenant,
      outlet: @outlet,
      name: "Notifier",
      email: "notifier@example.com",
      password: "123456",
      password_confirmation: "123456",
      role: "admin",
      user_status: "active"
    )
    @notification = Notification.create!(
      tenant: @tenant,
      user: @user,
      category: "system",
      title: "Test Notification",
      message: "Notification body"
    )
    @headers = { "Authorization" => "Bearer #{@user.signed_id(purpose: "api_access", expires_in: 30.days)}" }
  end

  test "notifications index returns paginated payload" do
    get "/api/v1/notifications", headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert_equal 1, body.dig("meta", "page")
    assert_equal @notification.title, body.dig("data", 0, "title")
  end

  test "mark notification as read" do
    patch "/api/v1/notifications/#{@notification.id}/mark_as_read", headers: @headers

    assert_response :success
    assert @notification.reload.read?
  end

  test "notification detail uses mobile deep link enum" do
    pm_notification = Notification.create!(
      tenant: @tenant,
      user: @user,
      category: "pm_due",
      title: "PM Due",
      message: "Schedule due soon",
      link_path: "/id/work_management/pm_schedules/7"
    )

    get "/api/v1/notifications/#{pm_notification.id}", headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert_equal "PM", body.dig("data", "deep_link", "module")
  end
end
