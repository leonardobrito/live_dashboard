defmodule LiveDashboardWeb.SensorLive do
  use LiveDashboardWeb, :live_view

  import LiveDashboardWeb.SensorComponents

  @topic "sensor_updates"

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket) do
      Phoenix.PubSub.subscribe(LiveDashboard.PubSub, @topic)
    end

    {:ok,
     assign(socket,
       sensor_value: LiveDashboard.Sensors.SensorServer.get_current_value(),
       audit_logs: LiveDashboard.Sensors.list_recent_resets()
     )}
  end

  @impl true
  def handle_info({:new_value, new_value}, socket) do
    {:noreply,
     assign(socket,
       sensor_value: new_value,
       audit_logs: LiveDashboard.Sensors.list_recent_resets()
     )}
  end

  @impl true
  def handle_event("reset_sensor", _params, socket) do
    LiveDashboard.Sensors.SensorServer.reset()
    {:noreply, socket}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="p-10 max-w-lg">
      <h1 class="text-2xl font-bold">Real-time Sensor</h1>

      <.render_sensor_value value={@sensor_value} />

      <.reset_button />

      <.render_audit_list audit_logs={@audit_logs} />
    </div>
    """
  end
end
