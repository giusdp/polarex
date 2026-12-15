defmodule Polarex.ProductUpdate do
  @moduledoc """
  Provides struct and type for a ProductUpdate
  """

  @type t :: %__MODULE__{
          attached_custom_fields: [Polarex.AttachedCustomFieldCreate.t()] | nil,
          description: String.t() | nil,
          external_id: String.t() | nil,
          is_archived: boolean | nil,
          medias: [String.t()] | nil,
          metadata: map | nil,
          name: String.t() | nil,
          prices:
            [
              Polarex.ExistingProductPrice.t()
              | Polarex.ProductPriceCustomCreate.t()
              | Polarex.ProductPriceFixedCreate.t()
              | Polarex.ProductPriceMeteredTiersCreate.t()
              | Polarex.ProductPriceMeteredUnitCreate.t()
              | Polarex.ProductPriceSeatBasedCreate.t()
              | Polarex.ProductPriceUnitBasedCreate.t()
            ]
            | nil,
          trial_interval: String.t() | nil,
          trial_interval_count: integer | nil,
          trial_payment_setup_required: boolean | nil,
          visibility: String.t() | nil
        }

  defstruct [
    :attached_custom_fields,
    :description,
    :external_id,
    :is_archived,
    :medias,
    :metadata,
    :name,
    :prices,
    :trial_interval,
    :trial_interval_count,
    :trial_payment_setup_required,
    :visibility
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      attached_custom_fields: [{Polarex.AttachedCustomFieldCreate, :t}],
      description: {:union, [:string, :null]},
      external_id: :string,
      is_archived: :boolean,
      medias: [string: "uuid4"],
      metadata: :map,
      name: :string,
      prices: [
        union: [
          {Polarex.ExistingProductPrice, :t},
          {Polarex.ProductPriceCustomCreate, :t},
          {Polarex.ProductPriceFixedCreate, :t},
          {Polarex.ProductPriceMeteredTiersCreate, :t},
          {Polarex.ProductPriceMeteredUnitCreate, :t},
          {Polarex.ProductPriceSeatBasedCreate, :t},
          {Polarex.ProductPriceUnitBasedCreate, :t}
        ]
      ],
      trial_interval: {:union, [{:enum, ["day", "week", "month", "year"]}, :null]},
      trial_interval_count: {:union, [:integer, :null]},
      trial_payment_setup_required: :boolean,
      visibility: {:enum, ["draft", "private", "public"]}
    ]
  end
end
