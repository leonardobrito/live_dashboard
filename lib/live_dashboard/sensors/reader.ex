defmodule LiveDashboard.Sensors.Reader do
  @moduledoc """
  Defines the behavior for sensor readers. Each reader must implement the `read_value/1`
  """

  @callback read_value(current :: float()) :: float()
end
