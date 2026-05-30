defmodule LiveDashboard.Sensors.SensorServer do
  @moduledoc """
  A GenServer for managing sensor values and broadcasting updates.
  """
  use GenServer

  @topic "sensor_updates"

  def start_link(_opts) do
    GenServer.start_link(__MODULE__, 25.0, name: __MODULE__)
  end

  def get_current_value do
    GenServer.call(__MODULE__, :get_value)
  end

  def reset do
    GenServer.cast(__MODULE__, :reset)
  end

  @impl true
  def init(initial_value) do
    :timer.send_interval(1000, self(), :tick)
    {:ok, initial_value}
  end

  @impl true
  def handle_call(:get_value, _from, current_value) do
    {:reply, current_value, current_value}
  end

  @impl true
  def handle_info(:tick, current_value) do
    reader = Application.get_env(:live_dashboard, :sensor_reader)
    new_value = reader.read_value(current_value)
    Phoenix.PubSub.broadcast(LiveDashboard.PubSub, @topic, {:new_value, new_value})

    {:noreply, new_value}
  end

  @impl true
  def handle_cast(:reset, current_value) do
    new_value = 25.0

    LiveDashboard.Sensors.create_audit_log(%{event_name: "reset", value: current_value})

    Phoenix.PubSub.broadcast(LiveDashboard.PubSub, @topic, {:new_value, new_value})
    {:noreply, new_value}
  end
end
