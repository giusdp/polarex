defmodule Polarex.CustomerMeterCreditsIDCreate do
  @moduledoc """
  Provides struct and type for a CustomerMeterCreditsIDCreate
  """

  @type t :: %__MODULE__{
          customer_id: String.t(),
          external_id: String.t() | nil,
          meter_id: String.t(),
          rollover: boolean | nil,
          units: integer
        }

  defstruct [:customer_id, :external_id, :meter_id, :rollover, :units]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      customer_id: {:string, "uuid4"},
      external_id: {:union, [:string, :null]},
      meter_id: {:string, "uuid4"},
      rollover: :boolean,
      units: :integer
    ]
  end
end
