defmodule Polarex.OrderProduct do
  @moduledoc """
  Provides struct and type for a OrderProduct
  """

  @type t :: %__MODULE__{
          catalog_id: String.t() | nil,
          created_at: DateTime.t(),
          description: String.t() | nil,
          id: String.t(),
          is_archived: boolean,
          is_current: boolean,
          is_recurring: boolean,
          metadata: map,
          meter_interval: String.t() | nil,
          meter_interval_count: integer | nil,
          modified_at: DateTime.t() | nil,
          name: String.t(),
          organization_id: String.t(),
          recurring_interval: String.t() | nil,
          recurring_interval_count: integer | nil,
          trial_interval: String.t() | nil,
          trial_interval_count: integer | nil,
          visibility: String.t()
        }

  defstruct [
    :catalog_id,
    :created_at,
    :description,
    :id,
    :is_archived,
    :is_current,
    :is_recurring,
    :metadata,
    :meter_interval,
    :meter_interval_count,
    :modified_at,
    :name,
    :organization_id,
    :recurring_interval,
    :recurring_interval_count,
    :trial_interval,
    :trial_interval_count,
    :visibility
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      catalog_id: {:union, [{:string, "uuid4"}, :null]},
      created_at: {:string, "date-time"},
      description: {:union, [:string, :null]},
      id: {:string, "uuid4"},
      is_archived: :boolean,
      is_current: :boolean,
      is_recurring: :boolean,
      metadata: :map,
      meter_interval: {:union, [{:enum, ["day", "week", "month", "year"]}, :null]},
      meter_interval_count: {:union, [:integer, :null]},
      modified_at: {:union, [{:string, "date-time"}, :null]},
      name: :string,
      organization_id: {:string, "uuid4"},
      recurring_interval: {:union, [{:enum, ["day", "week", "month", "year"]}, :null]},
      recurring_interval_count: {:union, [:integer, :null]},
      trial_interval: {:union, [{:enum, ["day", "week", "month", "year"]}, :null]},
      trial_interval_count: {:union, [:integer, :null]},
      visibility: {:enum, ["draft", "private", "public"]}
    ]
  end
end
