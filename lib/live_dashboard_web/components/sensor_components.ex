defmodule LiveDashboardWeb.SensorComponents do
  @moduledoc """
  A collection of Phoenix components for displaying sensor data and controls.
  """
  use Phoenix.Component

  @doc """
  Renders the current sensor value.
  """
  attr :value, :float, required: true
  def render_sensor_value(assigns) do
    ~H"""
    <p class="text-4xl mt-4 font-mono">
      <%= Float.round(@value, 2) %>°C
    </p>
    """
  end

  @doc """
  Renders a button to reset the sensor.
  """
  def reset_button(assigns) do
    ~H"""
    <button
      phx-click="reset_sensor"
      class="mt-6 bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded"
    >
      Reset Sensor
    </button>
    """
  end

  @doc """
  Renders the list of recent audit logs.
  """
  attr :audit_logs, :list, required: true
  def render_audit_list(assigns) do
    ~H"""
    <div class="mt-10">
      <h2 class="text-xl font-semibold mb-4">Recent Resets</h2>
      <%= if Enum.empty?(@audit_logs) do %>
        <p class="text-gray-500 italic">No resets recorded yet.</p>
      <% else %>
        <ul class="divide-y divide-gray-200">
          <%= for log <- @audit_logs do %>
            <li class="py-3">
              <div class="flex justify-between">
                <span class="font-medium text-gray-900">
                  Reset from <%= Float.round(log.value, 2) %>°C
                </span>
                <span class="text-sm text-gray-500"><%= log.inserted_at %></span>
              </div>
            </li>
          <% end %>
        </ul>
      <% end %>
    </div>
    """
  end
end
