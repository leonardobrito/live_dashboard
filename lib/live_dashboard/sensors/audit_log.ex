defmodule LiveDashboard.Sensors.AuditLog do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "audit_logs" do
    field :event_name, :string
    field :value, :float

    timestamps(type: :utc_datetime_usec)
  end

  @doc false
  def changeset(audit_log, attrs) do
    audit_log
    |> cast(attrs, [:event_name, :value])
    |> validate_required([:event_name, :value])
  end
end
