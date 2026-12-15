defmodule Polarex.CustomerStateMeter do
  @moduledoc """
  Provides struct and type for a CustomerStateMeter
  """

  @type t :: %__MODULE__{
          balance: number,
          consumed_units: number,
          created_at: DateTime.t(),
          credited_units: number,
          external_meter_id: String.t() | nil,
          id: String.t(),
          meter_id: String.t(),
          modified_at: DateTime.t() | nil
        }

  defstruct [
    :balance,
    :consumed_units,
    :created_at,
    :credited_units,
    :external_meter_id,
    :id,
    :meter_id,
    :modified_at
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      balance: :number,
      consumed_units: :number,
      created_at: {:string, "date-time"},
      credited_units: :number,
      external_meter_id: {:union, [:string, :null]},
      id: {:string, "uuid4"},
      meter_id: {:string, "uuid4"},
      modified_at: {:union, [{:string, "date-time"}, :null]}
    ]
  end
end
