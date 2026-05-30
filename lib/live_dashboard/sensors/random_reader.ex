defmodule LiveDashboard.Sensors.RandomReader do
  @moduledoc """
  A simple sensor reader that simulates real-time data by generating random values.
  """
  @behaviour LiveDashboard.Sensors.Reader

  @impl true
  def read_value(current) do
    current + (:rand.uniform() - 0.5) * 2
  end
end
