ExUnit.start()
Ecto.Adapters.SQL.Sandbox.mode(LiveDashboard.Repo, :manual)

# Define the mock for the sensor reader
Mox.defmock(LiveDashboard.Sensors.ReaderMock, for: LiveDashboard.Sensors.Reader)
