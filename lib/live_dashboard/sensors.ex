defmodule LiveDashboard.Sensors do
  @moduledoc """
  The Sensors context, responsible for managing sensor data and audit logs.
  """
  import Ecto.Query
  alias LiveDashboard.{Repo}
  alias LiveDashboard.Sensors.AuditLog

  @doc "List the 5 most recent reset events"
  def list_recent_resets do
    Repo.all(
      from a in AuditLog,
        order_by: [desc: a.inserted_at, desc: a.id],
        limit: 5
    )
  end

  @doc "Records a reset event in the database"
  def create_audit_log(attrs) do
    %AuditLog{}
    |> AuditLog.changeset(attrs)
    |> Repo.insert()
  end
end
