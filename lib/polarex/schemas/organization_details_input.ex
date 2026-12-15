defmodule Polarex.OrganizationDetailsInput do
  @moduledoc """
  Provides struct and type for a OrganizationDetailsInput
  """

  @type t :: %__MODULE__{
          pricing_models: [String.t()] | nil,
          product_description: String.t() | nil,
          selling_categories: [String.t()] | nil,
          switching: boolean | nil,
          switching_from: String.t() | nil
        }

  defstruct [
    :pricing_models,
    :product_description,
    :selling_categories,
    :switching,
    :switching_from
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      pricing_models: [:string],
      product_description: {:union, [:string, :null]},
      selling_categories: [:string],
      switching: :boolean,
      switching_from:
        {:union, [{:enum, ["paddle", "lemon_squeezy", "gumroad", "stripe", "other"]}, :null]}
    ]
  end
end
