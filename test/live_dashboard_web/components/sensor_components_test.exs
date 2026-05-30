defmodule LiveDashboardWeb.SensorComponentsTest do
  use LiveDashboardWeb.ConnCase, async: true
  import Phoenix.LiveViewTest
  import Phoenix.Component

  alias LiveDashboardWeb.SensorComponents

  test "render_sensor_value/1 renders the temperature correctly" do
    assigns = %{value: 25.432}
    html = render_component(&SensorComponents.render_sensor_value/1, assigns)

    assert html =~ "25.43°C"
    assert html =~ "font-mono"
  end

  test "render_audit_list/1 renders empty state message when no logs" do
    html = render_component(&SensorComponents.render_audit_list/1, audit_logs: [])
    assert html =~ "No resets recorded yet."
    refute html =~ "<ul"
  end

  test "reset_button/1 renders with the correct phx-click" do
    assigns = %{}
    html = render_component(&SensorComponents.reset_button/1, assigns)

    assert html =~ "phx-click=\"reset_sensor\""
    assert html =~ "Reset Sensor"
  end
end
