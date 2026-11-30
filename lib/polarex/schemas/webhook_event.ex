defmodule Polarex.WebhookEvent do
  @moduledoc """
  Provides struct and type for a WebhookEvent
  """

  @type t :: %__MODULE__{
          api_version: String.t(),
          created_at: DateTime.t(),
          id: String.t(),
          is_archived: boolean,
          last_http_code: integer | nil,
          modified_at: DateTime.t() | nil,
          payload: String.t() | nil,
          skipped: boolean,
          succeeded: boolean | nil,
          type: String.t()
        }

  defstruct [
    :api_version,
    :created_at,
    :id,
    :is_archived,
    :last_http_code,
    :modified_at,
    :payload,
    :skipped,
    :succeeded,
    :type
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      api_version: :string,
      created_at: {:string, "date-time"},
      id: {:string, "uuid4"},
      is_archived: :boolean,
      last_http_code: {:union, [:integer, :null]},
      modified_at: {:union, [{:string, "date-time"}, :null]},
      payload: {:union, [:string, :null]},
      skipped: :boolean,
      succeeded: {:union, [:boolean, :null]},
      type:
        {:enum,
         [
           "checkout.created",
           "checkout.updated",
           "checkout.expired",
           "customer.created",
           "customer.updated",
           "customer.deleted",
           "customer.state_changed",
           "customer_seat.assigned",
           "customer_seat.claimed",
           "customer_seat.revoked",
           "member.created",
           "member.updated",
           "member.deleted",
           "order.created",
           "order.updated",
           "order.paid",
           "order.refunded",
           "subscription.created",
           "subscription.updated",
           "subscription.active",
           "subscription.canceled",
           "subscription.uncanceled",
           "subscription.cycled",
           "subscription.revoked",
           "subscription.past_due",
           "subscription.paused",
           "subscription.resumed",
           "subscription.migrated",
           "refund.created",
           "refund.updated",
           "dispute.created",
           "dispute.updated",
           "product.created",
           "product.updated",
           "discount.created",
           "discount.updated",
           "discount.deleted",
           "benefit.created",
           "benefit.updated",
           "benefit_grant.created",
           "benefit_grant.cycled",
           "benefit_grant.updated",
           "benefit_grant.revoked",
           "organization.updated"
         ]}
    ]
  end
end
