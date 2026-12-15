defmodule Polarex.MeterCreditedMetadata do
  @moduledoc """
  Provides struct and type for a MeterCreditedMetadata
  """

  @type t :: %__MODULE__{
          catalog_migration_id: String.t() | nil,
          from_meter_id: String.t() | nil,
          meter_id: String.t(),
          reason: String.t() | nil,
          rollover: boolean,
          subscription_id: String.t() | nil,
          units: number
        }

  defstruct [
    :catalog_migration_id,
    :from_meter_id,
    :meter_id,
    :reason,
    :rollover,
    :subscription_id,
    :units
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      catalog_migration_id: :string,
      from_meter_id: :string,
      meter_id: :string,
      reason: {:enum, ["benefit", "manual", "meter_version_change", "overdraft"]},
      rollover: :boolean,
      subscription_id: :string,
      units: :number
    ]
  end
end
