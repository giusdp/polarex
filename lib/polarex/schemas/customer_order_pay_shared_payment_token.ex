defmodule Polarex.CustomerOrderPaySharedPaymentToken do
  @moduledoc """
  Provides struct and type for a CustomerOrderPaySharedPaymentToken
  """

  @type t :: %__MODULE__{
          billing_address: Polarex.AddressInput.t() | nil,
          billing_name: String.t() | nil,
          discount_code: String.t() | nil,
          shared_payment_token_id: String.t(),
          tax_id: String.t() | nil
        }

  defstruct [:billing_address, :billing_name, :discount_code, :shared_payment_token_id, :tax_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      billing_address: {Polarex.AddressInput, :t},
      billing_name: {:union, [:string, :null]},
      discount_code: {:union, [:string, :null]},
      shared_payment_token_id: :string,
      tax_id: {:union, [:string, :null]}
    ]
  end
end
