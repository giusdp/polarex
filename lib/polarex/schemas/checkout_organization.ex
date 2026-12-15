defmodule Polarex.CheckoutOrganization do
  @moduledoc """
  Provides struct and type for a CheckoutOrganization
  """

  @type t :: %__MODULE__{
          allow_customer_updates: boolean,
          avatar_url: String.t() | nil,
          created_at: DateTime.t(),
          display_name: String.t(),
          has_hosted_portal: boolean,
          id: String.t(),
          modified_at: DateTime.t() | nil,
          name: String.t() | nil,
          payment_ready: boolean,
          payment_unavailable_reason: String.t() | nil,
          proration_behavior: String.t(),
          slug: String.t() | nil
        }

  defstruct [
    :allow_customer_updates,
    :avatar_url,
    :created_at,
    :display_name,
    :has_hosted_portal,
    :id,
    :modified_at,
    :name,
    :payment_ready,
    :payment_unavailable_reason,
    :proration_behavior,
    :slug
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      allow_customer_updates: :boolean,
      avatar_url: {:union, [:string, :null]},
      created_at: {:string, "date-time"},
      display_name: :string,
      has_hosted_portal: :boolean,
      id: {:string, "uuid4"},
      modified_at: {:union, [{:string, "date-time"}, :null]},
      name: {:union, [:string, :null]},
      payment_ready: :boolean,
      payment_unavailable_reason:
        {:union, [{:enum, ["test_mode", "denied", "unavailable"]}, :null]},
      proration_behavior:
        {:union, const: "auto", enum: ["invoice", "prorate", "next_period", "reset"]},
      slug: {:union, [:string, :null]}
    ]
  end
end
