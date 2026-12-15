defmodule Polarex.LicenseKeyValidate do
  @moduledoc """
  Provides struct and type for a LicenseKeyValidate
  """

  @type t :: %__MODULE__{
          activation_id: String.t() | nil,
          benefit_id: String.t() | nil,
          conditions: map | nil,
          customer_id: String.t() | nil,
          external_benefit_id: String.t() | nil,
          external_customer_id: String.t() | nil,
          increment_usage: integer | nil,
          key: String.t(),
          organization_id: String.t()
        }

  defstruct [
    :activation_id,
    :benefit_id,
    :conditions,
    :customer_id,
    :external_benefit_id,
    :external_customer_id,
    :increment_usage,
    :key,
    :organization_id
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      activation_id: {:string, "uuid4"},
      benefit_id: {:string, "uuid4"},
      conditions: :map,
      customer_id: {:string, "uuid4"},
      external_benefit_id: :string,
      external_customer_id: :string,
      increment_usage: :integer,
      key: :string,
      organization_id: {:string, "uuid4"}
    ]
  end
end
