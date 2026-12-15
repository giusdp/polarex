defmodule Polarex.CheckoutConfirmSharedPaymentToken do
  @moduledoc """
  Provides struct and type for a CheckoutConfirmSharedPaymentToken
  """

  @type t :: %__MODULE__{
          allow_trial: false | nil,
          amount: integer | nil,
          custom_field_data: map | nil,
          customer_billing_address: Polarex.AddressInput.t() | nil,
          customer_billing_name: String.t() | nil,
          customer_email: String.t() | nil,
          customer_name: String.t() | nil,
          customer_tax_id: String.t() | nil,
          discount_code: String.t() | nil,
          is_business_customer: boolean | nil,
          locale: String.t() | nil,
          payment_method_type: String.t() | nil,
          product_id: String.t() | nil,
          seats: integer | nil,
          shared_payment_token_id: String.t(),
          units: integer | nil
        }

  defstruct [
    :allow_trial,
    :amount,
    :custom_field_data,
    :customer_billing_address,
    :customer_billing_name,
    :customer_email,
    :customer_name,
    :customer_tax_id,
    :discount_code,
    :is_business_customer,
    :locale,
    :payment_method_type,
    :product_id,
    :seats,
    :shared_payment_token_id,
    :units
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      allow_trial: {:const, false},
      amount: :integer,
      custom_field_data: :map,
      customer_billing_address: {Polarex.AddressInput, :t},
      customer_billing_name: {:union, [:string, :null]},
      customer_email: {:union, [{:string, "email"}, :null]},
      customer_name: {:union, [:string, :null]},
      customer_tax_id: {:union, [:string, :null]},
      discount_code: {:union, [:string, :null]},
      is_business_customer: :boolean,
      locale: {:union, [:string, :null]},
      payment_method_type: {:union, [:string, :null]},
      product_id: {:string, "uuid4"},
      seats: :integer,
      shared_payment_token_id: :string,
      units: :integer
    ]
  end
end
