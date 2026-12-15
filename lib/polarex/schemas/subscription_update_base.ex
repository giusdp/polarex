defmodule Polarex.SubscriptionUpdateBase do
  @moduledoc """
  Provides struct and type for a SubscriptionUpdateBase
  """

  @type t :: %__MODULE__{
          discount_id: String.t() | nil,
          external_product_id: String.t() | nil,
          metadata: map | nil,
          product_id: String.t() | nil,
          proration_behavior: String.t() | nil,
          trial_end: DateTime.t() | String.t() | nil
        }

  defstruct [
    :discount_id,
    :external_product_id,
    :metadata,
    :product_id,
    :proration_behavior,
    :trial_end
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      discount_id: {:union, [{:string, "uuid4"}, :null]},
      external_product_id: :string,
      metadata: :map,
      product_id: {:string, "uuid4"},
      proration_behavior:
        {:union, const: "auto", enum: ["invoice", "prorate", "next_period", "reset"]},
      trial_end: {:union, const: "now", string: "date-time"}
    ]
  end
end
