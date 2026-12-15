defmodule Polarex.DiscountFixedCreate do
  @moduledoc """
  Provides struct and type for a DiscountFixedCreate
  """

  @type t :: %__MODULE__{
          amounts: map,
          code: String.t() | nil,
          duration: String.t(),
          duration_in_months: integer | nil,
          ends_at: DateTime.t() | nil,
          max_redemptions: integer | nil,
          max_redemptions_per_customer: integer | nil,
          metadata: map | nil,
          name: String.t(),
          organization_id: String.t() | nil,
          products: [String.t()] | nil,
          starts_at: DateTime.t() | nil,
          type: String.t() | nil
        }

  defstruct [
    :amounts,
    :code,
    :duration,
    :duration_in_months,
    :ends_at,
    :max_redemptions,
    :max_redemptions_per_customer,
    :metadata,
    :name,
    :organization_id,
    :products,
    :starts_at,
    :type
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      amounts: :map,
      code: {:union, [:string, :null]},
      duration: {:enum, ["once", "forever", "repeating"]},
      duration_in_months: {:union, [:integer, :null]},
      ends_at: {:union, [{:string, "date-time"}, :null]},
      max_redemptions: {:union, [:integer, :null]},
      max_redemptions_per_customer: {:union, [:integer, :null]},
      metadata: :map,
      name: :string,
      organization_id: {:union, [{:string, "uuid4"}, :null]},
      products: {:union, [[string: "uuid4"], :null]},
      starts_at: {:union, [{:string, "date-time"}, :null]},
      type: {:const, "fixed"}
    ]
  end
end
