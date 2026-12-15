defmodule Polarex.CustomerStateSubscription do
  @moduledoc """
  Provides struct and type for a CustomerStateSubscription
  """

  @type t :: %__MODULE__{
          amount: integer,
          cancel_at_period_end: boolean,
          canceled_at: DateTime.t() | nil,
          created_at: DateTime.t(),
          currency: String.t(),
          current_period_end: DateTime.t(),
          current_period_start: DateTime.t(),
          custom_field_data: map | nil,
          discount_id: String.t() | nil,
          ends_at: DateTime.t() | nil,
          external_product_id: String.t() | nil,
          id: String.t(),
          metadata: map,
          meters: [Polarex.CustomerStateSubscriptionMeter.t()],
          modified_at: DateTime.t() | nil,
          product_id: String.t(),
          recurring_interval: String.t(),
          seats: integer | nil,
          started_at: DateTime.t(),
          status: String.t(),
          trial_end: DateTime.t() | nil,
          trial_start: DateTime.t() | nil,
          units: integer | nil
        }

  defstruct [
    :amount,
    :cancel_at_period_end,
    :canceled_at,
    :created_at,
    :currency,
    :current_period_end,
    :current_period_start,
    :custom_field_data,
    :discount_id,
    :ends_at,
    :external_product_id,
    :id,
    :metadata,
    :meters,
    :modified_at,
    :product_id,
    :recurring_interval,
    :seats,
    :started_at,
    :status,
    :trial_end,
    :trial_start,
    :units
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      amount: :integer,
      cancel_at_period_end: :boolean,
      canceled_at: {:union, [{:string, "date-time"}, :null]},
      created_at: {:string, "date-time"},
      currency: :string,
      current_period_end: {:string, "date-time"},
      current_period_start: {:string, "date-time"},
      custom_field_data: :map,
      discount_id: {:union, [{:string, "uuid4"}, :null]},
      ends_at: {:union, [{:string, "date-time"}, :null]},
      external_product_id: {:union, [:string, :null]},
      id: {:string, "uuid4"},
      metadata: :map,
      meters: [{Polarex.CustomerStateSubscriptionMeter, :t}],
      modified_at: {:union, [{:string, "date-time"}, :null]},
      product_id: {:string, "uuid4"},
      recurring_interval: {:enum, ["day", "week", "month", "year"]},
      seats: {:union, [:integer, :null]},
      started_at: {:string, "date-time"},
      status: {:enum, ["active", "trialing"]},
      trial_end: {:union, [{:string, "date-time"}, :null]},
      trial_start: {:union, [{:string, "date-time"}, :null]},
      units: {:union, [:integer, :null]}
    ]
  end
end
