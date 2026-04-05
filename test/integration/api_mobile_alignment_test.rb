# frozen_string_literal: true

require "test_helper"

class ApiMobileAlignmentTest < ActionDispatch::IntegrationTest
  setup do
    @tenant = Tenant.create!(name: "Mobile Tenant", code: "TEST_MOBILE", timezone: "Asia/Jakarta", status: "active")
    @outlet = @tenant.outlets.create!(name: "Main Outlet", code: "MAIN")
    @technician_role = Role.create!(name: "Technician", code: "technician")
    @manager_role = Role.create!(name: "Manager / Supervisor", code: "manager_supervisor")

    @user = User.create!(
      tenant: @tenant,
      outlet: @outlet,
      name: "Mobile Admin",
      email: "mobile.admin@example.com",
      password: "123456",
      password_confirmation: "123456",
      role: "admin",
      user_status: "active"
    )
    UserRole.create!(user: @user, role: @manager_role)

    @technician = User.create!(
      tenant: @tenant,
      outlet: @outlet,
      name: "Tech One",
      email: "tech.one@example.com",
      password: "123456",
      password_confirmation: "123456",
      role: "admin",
      user_status: "active"
    )
    UserRole.create!(user: @technician, role: @technician_role)

    @headers = { "Authorization" => "Bearer #{@user.signed_id(purpose: "api_access", expires_in: 30.days)}" }
  end

  test "logout returns success payload" do
    post "/api/v1/auth/logout", headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert_equal true, body.dig("data", "logged_out")
  end

  test "profile me returns mobile user fields" do
    get "/api/v1/profile/me", headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert_equal @user.name, body.dig("data", "full_name")
    assert_equal true, body.dig("data", "is_active")
    assert_equal "manager_supervisor", body.dig("data", "role_code")
  end

  test "users index returns technician option payload" do
    get "/api/v1/users", params: { technicians_only: true }, headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert_equal 1, body.dig("meta", "total_count")
    assert_equal @technician.name, body.dig("data", 0, "full_name")
    assert_equal "technician", body.dig("data", 0, "role_code")
  end

  test "technician select options endpoint supports explicit mobile contract" do
    get "/api/v1/select_options/technicians", params: { role: "technician", is_active: true }, headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert_equal 1, body.dig("meta", "total_count")
    assert_equal @technician.id, body.dig("data", 0, "id")
    assert_equal true, body.dig("data", 0, "is_active")
    assert_equal "technician", body.dig("data", 0, "role_code")
  end

  test "dashboard returns mobile summary fields" do
    get "/api/v1/dashboard", headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert body.dig("data").key?("open_work_orders")
    assert body.dig("data").key?("pending_requests")
    assert body.dig("data").key?("due_pm")
    assert body.dig("data").key?("overdue_items")
    assert body.dig("data").key?("recent_activities")
    assert body.dig("data").key?("notifications_summary")
  end

  test "users index returns paginated payload with full name and active flag" do
    get "/api/v1/users", headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert_equal true, body.dig("data", 0).key?("full_name")
    assert_equal true, body.dig("data", 0).key?("is_active")
  end

  test "stock movements index returns item aliases for part name and quantity" do
    sparepart = @tenant.spareparts.create!(
      part_code: "SP-OPEN-001",
      part_name: "Opening Bearing",
      unit: "pcs",
      standard_cost: 12000,
      current_stock: 10,
      min_stock: 1,
      is_active: true
    )

    document = @tenant.stock_movement_documents.create!(
      movement_date: Time.zone.parse("2026-03-18 08:00:00"),
      movement_type: "opening",
      reference_type: "opening",
      reference_no: "OPEN-001",
      notes: "Opening stock",
      created_by: @user,
      stock_movement_document_items_attributes: [
        {
          sparepart_id: sparepart.id,
          qty: 10,
          unit_cost: 12000,
          notes: "Opening line"
        }
      ]
    )

    get "/api/v1/stock_movements", headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]

    payload = body.fetch("data").find { |row| row["id"] == document.id }
    assert_not_nil payload

    assert_equal sparepart.id, payload["sparepart_id"]
    assert_equal "Opening Bearing", payload["part_name"]
    assert_equal "Opening Bearing", payload["sparepart_name"]
    assert_equal "10.0", payload["qty"].to_s
    assert_equal "10.0", payload["quantity"].to_s

    item = payload.fetch("items").first
    assert_equal "Opening Bearing", item["part_name"]
    assert_equal "Opening Bearing", item["sparepart_name"]
    assert_equal "10.0", item["qty"].to_s
    assert_equal "10.0", item["quantity"].to_s
  end

  test "stock movements create accepts legacy flat payload" do
    sparepart = @tenant.spareparts.create!(
      part_code: "SP-LEGACY-001",
      part_name: "Legacy Part",
      unit: "CAN",
      standard_cost: 5000,
      current_stock: 0,
      min_stock: 1,
      is_active: true
    )

    post "/api/v1/stock_movements",
         params: {
           movement_type: "in",
           sparepart_id: sparepart.id,
           qty: 10,
           unit: "CAN",
           reference_no: "1234",
           notes: "Test"
         },
         headers: @headers

    assert_response :created
    body = JSON.parse(response.body)
    assert body["success"]
    assert_equal "purchase_in", body.dig("data", "movement_type")
    assert_equal "manual", body.dig("data", "reference_type")
    assert_equal sparepart.id, body.dig("data", "sparepart_id")
    assert_equal "Legacy Part", body.dig("data", "part_name")
    assert_equal 1, body.dig("data", "items").size
    assert_equal sparepart.id, body.dig("data", "items", 0, "sparepart_id")
    assert_equal "Legacy Part", body.dig("data", "items", 0, "part_name")
    assert_equal "10.0", body.dig("data", "items", 0, "quantity").to_s
  end
end
