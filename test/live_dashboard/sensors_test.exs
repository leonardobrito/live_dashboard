defmodule LiveDashboard.SensorsTest do
  use LiveDashboard.DataCase

  alias LiveDashboard.Sensors
  alias LiveDashboard.Sensors.AuditLog

  describe "audit_logs" do
    test "list_recent_resets/0 returns the most recent logs" do
      # Use UTC datetime with microsecond precision for deterministic sorting in tests
      now = DateTime.utc_now() |> DateTime.truncate(:microsecond)
      old = DateTime.add(now, -10, :second)

      Repo.insert!(%AuditLog{event_name: "reset", value: 10.0, inserted_at: old})
      Repo.insert!(%AuditLog{event_name: "reset", value: 20.0, inserted_at: now})

      logs = Sensors.list_recent_resets()

      assert length(logs) == 2
      assert hd(logs).value == 20.0
    end

    test "create_audit_log/1 with valid data creates a log" do
      valid_attrs = %{event_name: "reset", value: 42.0}

      assert {:ok, %AuditLog{} = log} = Sensors.create_audit_log(valid_attrs)
      assert log.event_name == "reset"
      assert log.value == 42.0
    end

    test "create_audit_log/1 with invalid data returns error changeset" do
      invalid_attrs = %{event_name: nil, value: nil}

      assert {:error, %Ecto.Changeset{}} = Sensors.create_audit_log(invalid_attrs)
    end
  end
end
