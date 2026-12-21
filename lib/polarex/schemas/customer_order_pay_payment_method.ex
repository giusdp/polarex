defmodule Polarex.CustomerOrderPayPaymentMethod do
  @moduledoc """
  Provides struct and type for a CustomerOrderPayPaymentMethod
  """

  @type t :: %__MODULE__{
          billing_address: Polarex.AddressInput.t() | nil,
          billing_name: String.t() | nil,
          discount_code: String.t() | nil,
          payment_method_id: String.t(),
          return_url: String.t() | nil,
          tax_id: String.t() | nil
        }

  defstruct [
    :billing_address,
    :billing_name,
    :discount_code,
    :payment_method_id,
    :return_url,
    :tax_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      billing_address: {Polarex.AddressInput, :t},
      billing_name: {:union, [:string, :null]},
      discount_code: {:union, [:string, :null]},
      payment_method_id: {:string, "uuid4"},
      return_url: {:union, [:string, :null]},
      tax_id: {:union, [:string, :null]}
    ]
  end
end
