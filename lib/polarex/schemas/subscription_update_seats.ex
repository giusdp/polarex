defmodule Polarex.SubscriptionUpdateSeats do
  @moduledoc """
  Provides struct and type for a SubscriptionUpdateSeats
  """

  @type t :: %__MODULE__{proration_behavior: String.t() | nil, seats: integer}

  defstruct [:proration_behavior, :seats]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      proration_behavior:
        {:union, const: "auto", enum: ["invoice", "prorate", "next_period", "reset"]},
      seats: :integer
    ]
  end
end
