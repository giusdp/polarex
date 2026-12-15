defmodule Polarex.LicenseKeySubscription do
  @moduledoc """
  Provides struct and type for a LicenseKeySubscription
  """

  @type t :: %__MODULE__{
          cancel_at_period_end: boolean,
          current_period_end: DateTime.t(),
          current_period_start: DateTime.t(),
          ends_at: DateTime.t() | nil,
          id: String.t(),
          status: String.t()
        }

  defstruct [
    :cancel_at_period_end,
    :current_period_end,
    :current_period_start,
    :ends_at,
    :id,
    :status
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      cancel_at_period_end: :boolean,
      current_period_end: {:string, "date-time"},
      current_period_start: {:string, "date-time"},
      ends_at: {:union, [{:string, "date-time"}, :null]},
      id: {:string, "uuid4"},
      status:
        {:enum,
         [
           "incomplete",
           "incomplete_expired",
           "trialing",
           "active",
           "past_due",
           "canceled",
           "unpaid",
           "paused",
           "trial_ended"
         ]}
    ]
  end
end
