defmodule LiveDashboard.Sensors.SensorServerTest do
  @moduledoc false

  use LiveDashboard.DataCase, async: false
  import Mox

  alias LiveDashboard.Sensors.SensorServer
  setup :verify_on_exit!

  test "handle_info(:tick, state) updates the value using the configured reader" do
    current_value = 25.0
    expected_value = 100.0

    expect(LiveDashboard.Sensors.ReaderMock, :read_value, fn ^current_value -> expected_value end)

    assert {:noreply, ^expected_value} = SensorServer.handle_info(:tick, current_value)
  end
end
