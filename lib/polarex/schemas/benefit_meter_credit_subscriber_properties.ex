defmodule Polarex.BenefitMeterCreditSubscriberProperties do
  @moduledoc """
  Provides struct and type for a BenefitMeterCreditSubscriberProperties
  """

  @type t :: %__MODULE__{
          meter_id: String.t(),
          prorate: boolean | nil,
          rollover: boolean,
          units: integer
        }

  defstruct [:meter_id, :prorate, :rollover, :units]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [meter_id: {:string, "uuid4"}, prorate: :boolean, rollover: :boolean, units: :integer]
  end
end
