defmodule Polarex.PendingSubscriptionUpdate do
  @moduledoc """
  Provides struct and type for a PendingSubscriptionUpdate
  """

  @type t :: %__MODULE__{
          applies_at: DateTime.t(),
          catalog_migration_id: String.t() | nil,
          created_at: DateTime.t(),
          discount_id: String.t() | nil,
          discount_unset: boolean,
          id: String.t(),
          modified_at: DateTime.t() | nil,
          product_id: String.t() | nil,
          seats: integer | nil,
          units: integer | nil
        }

  defstruct [
    :applies_at,
    :catalog_migration_id,
    :created_at,
    :discount_id,
    :discount_unset,
    :id,
    :modified_at,
    :product_id,
    :seats,
    :units
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      applies_at: {:string, "date-time"},
      catalog_migration_id: {:union, [{:string, "uuid4"}, :null]},
      created_at: {:string, "date-time"},
      discount_id: {:union, [{:string, "uuid4"}, :null]},
      discount_unset: :boolean,
      id: {:string, "uuid4"},
      modified_at: {:union, [{:string, "date-time"}, :null]},
      product_id: {:union, [{:string, "uuid4"}, :null]},
      seats: {:union, [:integer, :null]},
      units: {:union, [:integer, :null]}
    ]
  end
end
