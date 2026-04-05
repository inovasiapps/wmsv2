# frozen_string_literal: true

require "test_helper"

class ApiAuthFlowTest < ActionDispatch::IntegrationTest
  setup do
    @tenant = Tenant.create!(name: "Test Tenant", code: "TEST_AUTH", timezone: "Asia/Jakarta", status: "active")
    @outlet = @tenant.outlets.create!(name: "Main Outlet", code: "MAIN")
    @user = User.create!(
      tenant: @tenant,
      outlet: @outlet,
      name: "API Tester",
      email: "api.tester@example.com",
      password: "123456",
      password_confirmation: "123456",
      role: "admin",
      user_status: "active"
    )
  end

  test "login returns access token and refresh token" do
    post "/api/v1/auth/login", params: { email: @user.email, password: "123456" }

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert body.dig("data", "access_token").present?
    assert body.dig("data", "refresh_token").present?
  end

  test "refresh returns new access token" do
    refresh_token = @user.signed_id(purpose: "api_refresh", expires_in: 60.days)

    post "/api/v1/auth/refresh", params: { refresh_token: refresh_token }

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert body.dig("data", "access_token").present?
    assert body.dig("data", "refresh_token").present?
    assert_equal @user.id, body.dig("data", "user", "id")
    assert_equal @user.name, body.dig("data", "user", "full_name")
  end
end
