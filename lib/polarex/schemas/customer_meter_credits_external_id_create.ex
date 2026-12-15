defmodule Polarex.CustomerMeterCreditsExternalIDCreate do
  @moduledoc """
  Provides struct and type for a CustomerMeterCreditsExternalIDCreate
  """

  @type t :: %__MODULE__{
          external_customer_id: String.t(),
          external_id: String.t() | nil,
          external_meter_id: String.t(),
          rollover: boolean | nil,
          units: integer
        }

  defstruct [:external_customer_id, :external_id, :external_meter_id, :rollover, :units]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      external_customer_id: :string,
      external_id: {:union, [:string, :null]},
      external_meter_id: :string,
      rollover: :boolean,
      units: :integer
    ]
  end
end
