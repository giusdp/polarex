defmodule Polarex.DiscountUpdate do
  @moduledoc """
  Provides struct and type for a DiscountUpdate
  """

  @type t :: %__MODULE__{
          amounts: map | nil,
          basis_points: integer | nil,
          code: String.t() | nil,
          duration: String.t() | nil,
          duration_in_months: integer | nil,
          ends_at: DateTime.t() | nil,
          max_redemptions: integer | nil,
          max_redemptions_per_customer: integer | nil,
          metadata: map | nil,
          name: String.t() | nil,
          products: [String.t()] | nil,
          starts_at: DateTime.t() | nil,
          type: String.t() | nil
        }

  defstruct [
    :amounts,
    :basis_points,
    :code,
    :duration,
    :duration_in_months,
    :ends_at,
    :max_redemptions,
    :max_redemptions_per_customer,
    :metadata,
    :name,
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
      basis_points: :integer,
      code: {:union, [:string, :null]},
      duration: {:enum, ["once", "forever", "repeating"]},
      duration_in_months: :integer,
      ends_at: {:union, [{:string, "date-time"}, :null]},
      max_redemptions: {:union, [:integer, :null]},
      max_redemptions_per_customer: {:union, [:integer, :null]},
      metadata: :map,
      name: :string,
      products: [string: "uuid4"],
      starts_at: {:union, [{:string, "date-time"}, :null]},
      type: {:enum, ["fixed", "percentage"]}
    ]
  end
end
