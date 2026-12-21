defmodule Polarex.CustomerOrderPayConfirmationToken do
  @moduledoc """
  Provides struct and type for a CustomerOrderPayConfirmationToken
  """

  @type t :: %__MODULE__{
          billing_address: Polarex.AddressInput.t() | nil,
          billing_name: String.t() | nil,
          confirmation_token_id: String.t(),
          discount_code: String.t() | nil,
          payment_processor: String.t(),
          return_url: String.t() | nil,
          tax_id: String.t() | nil
        }

  defstruct [
    :billing_address,
    :billing_name,
    :confirmation_token_id,
    :discount_code,
    :payment_processor,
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
      confirmation_token_id: :string,
      discount_code: {:union, [:string, :null]},
      payment_processor: {:const, "stripe"},
      return_url: {:union, [:string, :null]},
      tax_id: {:union, [:string, :null]}
    ]
  end
end
