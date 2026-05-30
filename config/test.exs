import Config

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :live_dashboard, LiveDashboard.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "live_dashboard_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: 10

config :live_dashboard, :sensor_reader, LiveDashboard.Sensors.ReaderMock

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :live_dashboard, LiveDashboardWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "7DDgsbwdGeAHj2issUEvyWGKuCRsEgEqHWw8w8HjWpcxfzdxO4yaKJVcFqnIsiyU",
  server: false

# In test we don't send emails.
# config :live_dashboard, LiveDashboard.Mailer, adapter: Swoosh.Adapters.Test

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Use a mock for the sensor reader in tests
config :live_dashboard, :sensor_reader, LiveDashboard.Sensors.ReaderMock
