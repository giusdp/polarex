defmodule Polarex.OrderCreateExternalCustomer do
  @moduledoc """
  Provides struct and type for a OrderCreateExternalCustomer
  """

  @type t :: %__MODULE__{
          amount: integer | nil,
          currency: String.t() | nil,
          custom_field_data: map | nil,
          description: String.t() | nil,
          external_customer_id: String.t(),
          metadata: map | nil,
          organization_id: String.t() | nil,
          product_id: String.t(),
          units: integer | nil
        }

  defstruct [
    :amount,
    :currency,
    :custom_field_data,
    :description,
    :external_customer_id,
    :metadata,
    :organization_id,
    :product_id,
    :units
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      amount: {:union, [:integer, :null]},
      currency: {:union, [:string, :null]},
      custom_field_data: :map,
      description: {:union, [:string, :null]},
      external_customer_id: :string,
      metadata: :map,
      organization_id: {:union, [{:string, "uuid4"}, :null]},
      product_id: {:string, "uuid4"},
      units: {:union, [:integer, :null]}
    ]
  end
end
