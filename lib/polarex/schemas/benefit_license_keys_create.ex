defmodule Polarex.BenefitLicenseKeysCreate do
  @moduledoc """
  Provides struct and type for a BenefitLicenseKeysCreate
  """

  @type t :: %__MODULE__{
          description: String.t(),
          external_id: String.t() | nil,
          metadata: map | nil,
          organization_id: String.t() | nil,
          properties: Polarex.BenefitLicenseKeysCreateProperties.t(),
          type: String.t(),
          visibility: String.t() | nil
        }

  defstruct [
    :description,
    :external_id,
    :metadata,
    :organization_id,
    :properties,
    :type,
    :visibility
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      description: :string,
      external_id: :string,
      metadata: :map,
      organization_id: {:union, [{:string, "uuid4"}, :null]},
      properties: {Polarex.BenefitLicenseKeysCreateProperties, :t},
      type: {:const, "license_keys"},
      visibility: {:union, [{:enum, ["draft", "private", "public"]}, :null]}
    ]
  end
end
