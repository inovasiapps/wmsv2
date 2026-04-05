# frozen_string_literal: true

require "test_helper"

class ApiWorkOrderSparepartsTest < ActionDispatch::IntegrationTest
  setup do
    @tenant = Tenant.create!(name: "Spareparts Tenant", code: "SPAREPARTS_TENANT", timezone: "Asia/Jakarta", status: "active")
    @outlet = @tenant.outlets.create!(name: "Main Outlet", code: "MAIN")

    @manager_role = Role.find_or_create_by!(name: "Manager / Supervisor", code: "manager_supervisor")
    @technician_role = Role.find_or_create_by!(name: "Technician", code: "technician")

    @user = User.create!(
      tenant: @tenant,
      outlet: @outlet,
      name: "Maintenance Manager",
      email: "wo.spareparts.manager@example.com",
      password: "123456",
      password_confirmation: "123456",
      role: "admin",
      user_status: "active"
    )
    UserRole.create!(user: @user, role: @manager_role)

    @technician = User.create!(
      tenant: @tenant,
      outlet: @outlet,
      name: "Maintenance Tech",
      email: "wo.spareparts.tech@example.com",
      password: "123456",
      password_confirmation: "123456",
      role: "admin",
      user_status: "active"
    )
    UserRole.create!(user: @technician, role: @technician_role)

    @department = @tenant.departments.create!(name: "Maintenance", code: "MNT")
    @location = @tenant.asset_locations.create!(name: "Line A", code: "LINE-A")
    @category = @tenant.asset_categories.create!(name: "Utilities", code: "UTIL")
    @asset = @tenant.assets.create!(
      asset_code: "AST-001",
      asset_name: "Air Compressor 1",
      asset_category: @category,
      asset_location: @location,
      department: @department,
      status: "active"
    )

    @sparepart_one = @tenant.spareparts.create!(
      part_code: "SP-BRG-001",
      part_name: "Bearing 6204",
      unit: "pcs",
      standard_cost: 15000,
      current_stock: 10,
      min_stock: 1,
      is_active: true
    )
    @sparepart_two = @tenant.spareparts.create!(
      part_code: "SP-BLT-002",
      part_name: "Drive Belt",
      unit: "pcs",
      standard_cost: 25000,
      current_stock: 10,
      min_stock: 1,
      is_active: true
    )

    Current.user = @user
    Current.set_tenant(@tenant)
    Current.set_outlet(@outlet)
    @work_order = @tenant.work_orders.create!(
      asset: @asset,
      assigned_to: @technician,
      wo_type: "corrective",
      source_type: "manual",
      title: "Bearing replacement",
      priority: "medium",
      status: "assigned"
    )
    Current.reset

    @headers = { "Authorization" => "Bearer #{@user.signed_id(purpose: "api_access", expires_in: 30.days)}" }
  end

  test "bulk update spareparts persists rows and returns them in work order detail" do
    patch "/api/v1/work_orders/#{@work_order.id}/update_spareparts",
          params: {
            spareparts: [
              {
                sparepart_id: @sparepart_one.id,
                part_code: @sparepart_one.part_code,
                part_name: @sparepart_one.part_name,
                qty: 2,
                unit: "pcs",
                cost: 15000,
                notes: "Penggantian bearing"
              }
            ]
          },
          headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert body["success"]
    assert_equal 1, body.dig("data", "spareparts").size

    line = @work_order.work_order_spareparts.find_by!(sparepart_id: @sparepart_one.id)
    assert_equal "SP-BRG-001", line.part_code
    assert_equal "Bearing 6204", line.part_name

    get "/api/v1/work_orders/#{@work_order.id}", headers: @headers

    assert_response :success
    body = JSON.parse(response.body)
    assert_equal 1, body.dig("data", "spareparts").size
    assert_equal line.id, body.dig("data", "spareparts", 0, "id")
    assert_equal @work_order.id, body.dig("data", "spareparts", 0, "work_order_id")
    assert_equal "SP-BRG-001", body.dig("data", "spareparts", 0, "part_code")
  end

  test "bulk update removes rows omitted from payload" do
    existing = @work_order.work_order_spareparts.create!(
      tenant: @tenant,
      sparepart: @sparepart_one,
      qty: 1,
      unit: "pcs",
      cost: 15000
    )

    patch "/api/v1/work_orders/#{@work_order.id}/update_spareparts",
          params: {
            spareparts: [
              {
                sparepart_id: @sparepart_two.id,
                qty: 3,
                unit: "pcs",
                cost: 25000
              }
            ]
          },
          headers: @headers

    assert_response :success
    assert_not WorkOrderSparepart.exists?(existing.id)
    assert_equal [@sparepart_two.id], @work_order.reload.work_order_spareparts.pluck(:sparepart_id)
  end

  test "crud work order spareparts endpoints create update and delete rows" do
    post "/api/v1/work_order_spareparts",
         params: {
           work_order_id: @work_order.id,
           sparepart_id: @sparepart_one.id,
           qty: 2,
           unit: "pcs",
           cost: 15000,
           notes: "Initial install"
         },
         headers: @headers

    assert_response :created
    body = JSON.parse(response.body)
    line_id = body.dig("data", "id")
    assert_equal @work_order.id, body.dig("data", "work_order_id")
    assert_equal "SP-BRG-001", body.dig("data", "part_code")

    patch "/api/v1/work_order_spareparts/#{line_id}",
          params: {
            qty: 5,
            notes: "Adjusted qty"
          },
          headers: @headers

    assert_response :success
    assert_equal 5.to_d, WorkOrderSparepart.find(line_id).qty

    delete "/api/v1/work_order_spareparts/#{line_id}", headers: @headers

    assert_response :success
    assert_not WorkOrderSparepart.exists?(line_id)
  end
end
