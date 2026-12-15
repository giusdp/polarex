defmodule Polarex.CustomerPortal.Subscriptions do
  @moduledoc """
  Provides API endpoints related to customer portal/subscriptions
  """

  @default_client Polarex.Support.Client

  @doc """
  Cancel Subscription

  Cancel a subscription of the authenticated customer.
  """
  @spec cancel(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerSubscription.t()} | {:error, Polarex.Error.t()}
  def cancel(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerPortal.Subscriptions, :cancel},
      url: "/v1/customer-portal/subscriptions/#{id}",
      method: :delete,
      response: [
        {200, {Polarex.CustomerSubscription, :t}},
        {403, {Polarex.AlreadyCanceledSubscription, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Subscription

  Get a subscription for the authenticated customer.

  **Scopes**: `customer_portal:read` `customer_portal:write`
  """
  @spec get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerSubscription.t()} | {:error, Polarex.Error.t()}
  def get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerPortal.Subscriptions, :get},
      url: "/v1/customer-portal/subscriptions/#{id}",
      method: :get,
      response: [
        {200, {Polarex.CustomerSubscription, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Subscriptions

  List subscriptions of the authenticated customer.

  **Scopes**: `customer_portal:read` `customer_portal:write`

  ## Options

    * `product_id`: Filter by product ID.
    * `active`: Filter by active or cancelled subscription.
    * `query`: Search by product or organization name.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec list(opts :: keyword) ::
          {:ok, Polarex.ListResourceCustomerSubscription.t()} | {:error, Polarex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:active, :limit, :page, :product_id, :query, :sorting])

    client.request(%{
      args: [],
      call: {Polarex.CustomerPortal.Subscriptions, :list},
      url: "/v1/customer-portal/subscriptions/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceCustomerSubscription, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Subscription

  Update a subscription of the authenticated customer.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(
          id :: String.t(),
          body ::
            Polarex.CustomerSubscriptionCancel.t()
            | Polarex.CustomerSubscriptionPause.t()
            | Polarex.CustomerSubscriptionResume.t()
            | Polarex.CustomerSubscriptionUpdateClear.t()
            | Polarex.CustomerSubscriptionUpdateProduct.t()
            | Polarex.CustomerSubscriptionUpdateSeats.t()
            | Polarex.CustomerSubscriptionUpdateUnits.t(),
          opts :: keyword
        ) :: {:ok, Polarex.CustomerSubscription.t()} | {:error, Polarex.Error.t()}
  def update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.CustomerPortal.Subscriptions, :update},
      url: "/v1/customer-portal/subscriptions/#{id}",
      body: body,
      method: :patch,
      request: [
        {"application/json",
         {:union,
          [
            {Polarex.CustomerSubscriptionCancel, :t},
            {Polarex.CustomerSubscriptionPause, :t},
            {Polarex.CustomerSubscriptionResume, :t},
            {Polarex.CustomerSubscriptionUpdateClear, :t},
            {Polarex.CustomerSubscriptionUpdateProduct, :t},
            {Polarex.CustomerSubscriptionUpdateSeats, :t},
            {Polarex.CustomerSubscriptionUpdateUnits, :t}
          ]}}
      ],
      response: [
        {200, {Polarex.CustomerSubscription, :t}},
        {402, {Polarex.PaymentFailed, :t}},
        {403,
         {:union,
          [
            {Polarex.AlreadyCanceledSubscription, :t},
            {Polarex.PauseResumeNotAllowed, :t},
            {Polarex.UpdateSubscriptionPlanNotAllowed, :t},
            {Polarex.UpdateSubscriptionSeatsNotAllowed, :t},
            {Polarex.UpdateSubscriptionUnitsNotAllowed, :t}
          ]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409,
         {:union,
          [{Polarex.PaymentMethodRequired, :t}, {Polarex.SubscriptionNotScheduledToCancel, :t}]}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
