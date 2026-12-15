defmodule Polarex.OrderCreateExternalProduct do
  @moduledoc """
  Provides struct and type for a OrderCreateExternalProduct
  """

  @type t :: %__MODULE__{
          amount: integer | nil,
          currency: String.t() | nil,
          custom_field_data: map | nil,
          customer_id: String.t(),
          description: String.t() | nil,
          external_product_id: String.t(),
          metadata: map | nil,
          organization_id: String.t() | nil,
          units: integer | nil
        }

  defstruct [
    :amount,
    :currency,
    :custom_field_data,
    :customer_id,
    :description,
    :external_product_id,
    :metadata,
    :organization_id,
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
      customer_id: {:string, "uuid4"},
      description: {:union, [:string, :null]},
      external_product_id: :string,
      metadata: :map,
      organization_id: {:union, [{:string, "uuid4"}, :null]},
      units: {:union, [:integer, :null]}
    ]
  end
end
