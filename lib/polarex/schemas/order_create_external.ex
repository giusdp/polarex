defmodule Polarex.OrderCreateExternal do
  @moduledoc """
  Provides struct and type for a OrderCreateExternal
  """

  @type t :: %__MODULE__{
          amount: integer | nil,
          currency: String.t() | nil,
          custom_field_data: map | nil,
          description: String.t() | nil,
          external_customer_id: String.t(),
          external_product_id: String.t(),
          metadata: map | nil,
          organization_id: String.t() | nil,
          units: integer | nil
        }

  defstruct [
    :amount,
    :currency,
    :custom_field_data,
    :description,
    :external_customer_id,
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
      description: {:union, [:string, :null]},
      external_customer_id: :string,
      external_product_id: :string,
      metadata: :map,
      organization_id: {:union, [{:string, "uuid4"}, :null]},
      units: {:union, [:integer, :null]}
    ]
  end
end
