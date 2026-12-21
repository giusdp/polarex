defmodule Polarex.PlatformWebhookEndpointWithSecret do
  @moduledoc """
  Provides struct and type for a PlatformWebhookEndpointWithSecret
  """

  @type t :: %__MODULE__{
          api_version: String.t(),
          created_at: DateTime.t(),
          enabled: boolean,
          events: [String.t()],
          format: String.t(),
          id: String.t(),
          modified_at: DateTime.t() | nil,
          name: String.t() | nil,
          platform_id: String.t(),
          secret: String.t(),
          url: String.t()
        }

  defstruct [
    :api_version,
    :created_at,
    :enabled,
    :events,
    :format,
    :id,
    :modified_at,
    :name,
    :platform_id,
    :secret,
    :url
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      api_version: :string,
      created_at: {:string, "date-time"},
      enabled: :boolean,
      events: [
        enum: [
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
        ]
      ],
      format: {:const, "raw"},
      id: {:string, "uuid4"},
      modified_at: {:union, [{:string, "date-time"}, :null]},
      name: {:union, [:string, :null]},
      platform_id: {:string, "uuid4"},
      secret: :string,
      url: :string
    ]
  end
end
