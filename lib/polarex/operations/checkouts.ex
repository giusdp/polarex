defmodule Polarex.Checkouts do
  @moduledoc """
  Provides API endpoints related to checkouts
  """

  @default_client Polarex.Support.Client

  @doc """
  Confirm Checkout Session from Client

  Confirm a checkout session by client secret.

  Orders and subscriptions will be processed.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec checkouts_client_confirm(
          client_secret :: String.t(),
          body ::
            Polarex.CheckoutConfirmSharedPaymentToken.t() | Polarex.CheckoutConfirmStripe.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.CheckoutPublicConfirmed.t()}
          | {:error,
             Polarex.AlreadyActiveSubscriptionError.t()
             | Polarex.CheckoutLocked.t()
             | Polarex.DiscountRedemptionLimitReached.t()
             | Polarex.ExpiredCheckoutError.t()
             | Polarex.HTTPValidationError.t()
             | Polarex.NotOpenCheckout.t()
             | Polarex.NotPermitted.t()
             | Polarex.PaymentError.t()
             | Polarex.PaymentNotReady.t()
             | Polarex.ResourceNotFound.t()
             | Polarex.SharedPaymentTokenError.t()
             | Polarex.TrialAlreadyRedeemed.t()}
  def checkouts_client_confirm(client_secret, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [client_secret: client_secret, body: body],
      call: {Polarex.Checkouts, :checkouts_client_confirm},
      url: "/v1/checkouts/client/#{client_secret}/confirm",
      body: body,
      method: :post,
      request: [
        {"application/json",
         {:union,
          [{Polarex.CheckoutConfirmSharedPaymentToken, :t}, {Polarex.CheckoutConfirmStripe, :t}]}}
      ],
      response: [
        {200, {Polarex.CheckoutPublicConfirmed, :t}},
        {400, {:union, [{Polarex.PaymentError, :t}, {Polarex.SharedPaymentTokenError, :t}]}},
        {403,
         {:union,
          [
            {Polarex.AlreadyActiveSubscriptionError, :t},
            {Polarex.DiscountRedemptionLimitReached, :t},
            {Polarex.NotOpenCheckout, :t},
            {Polarex.NotPermitted, :t},
            {Polarex.PaymentNotReady, :t},
            {Polarex.TrialAlreadyRedeemed, :t}
          ]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.CheckoutLocked, :t}},
        {410, {Polarex.ExpiredCheckoutError, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Checkout Session from Client

  Get a checkout session by client secret.
  """
  @spec checkouts_client_get(client_secret :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CheckoutPublic.t()}
          | {:error,
             Polarex.ExpiredCheckoutError.t()
             | Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()
             | Polarex.ResourceNotFound.t()}
  def checkouts_client_get(client_secret, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [client_secret: client_secret],
      call: {Polarex.Checkouts, :checkouts_client_get},
      url: "/v1/checkouts/client/#{client_secret}",
      method: :get,
      response: [
        {200, {Polarex.CheckoutPublic, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {410, {Polarex.ExpiredCheckoutError, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Checkout Session from Client

  Update a checkout session by client secret.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec checkouts_client_update(
          client_secret :: String.t(),
          body :: Polarex.CheckoutUpdatePublic.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.CheckoutPublic.t()}
          | {:error,
             Polarex.AlreadyActiveSubscriptionError.t()
             | Polarex.CheckoutLocked.t()
             | Polarex.DiscountRedemptionLimitReached.t()
             | Polarex.ExpiredCheckoutError.t()
             | Polarex.HTTPValidationError.t()
             | Polarex.NotOpenCheckout.t()
             | Polarex.NotPermitted.t()
             | Polarex.PaymentNotReady.t()
             | Polarex.ResourceNotFound.t()
             | Polarex.TrialAlreadyRedeemed.t()}
  def checkouts_client_update(client_secret, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [client_secret: client_secret, body: body],
      call: {Polarex.Checkouts, :checkouts_client_update},
      url: "/v1/checkouts/client/#{client_secret}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.CheckoutUpdatePublic, :t}}],
      response: [
        {200, {Polarex.CheckoutPublic, :t}},
        {403,
         {:union,
          [
            {Polarex.AlreadyActiveSubscriptionError, :t},
            {Polarex.DiscountRedemptionLimitReached, :t},
            {Polarex.NotOpenCheckout, :t},
            {Polarex.NotPermitted, :t},
            {Polarex.PaymentNotReady, :t},
            {Polarex.TrialAlreadyRedeemed, :t}
          ]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.CheckoutLocked, :t}},
        {410, {Polarex.ExpiredCheckoutError, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Create Checkout Session

  Create a checkout session.

  **Scopes**: `checkouts:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec checkouts_create(
          body :: Polarex.CheckoutProductsCreate.t() | Polarex.CheckoutProductsExternalCreate.t(),
          opts :: keyword
        ) :: {:ok, Polarex.Checkout.t()} | {:error, Polarex.HTTPValidationError.t()}
  def checkouts_create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.Checkouts, :checkouts_create},
      url: "/v1/checkouts/",
      body: body,
      method: :post,
      request: [
        {"application/json",
         {:union,
          [{Polarex.CheckoutProductsCreate, :t}, {Polarex.CheckoutProductsExternalCreate, :t}]}}
      ],
      response: [{201, {Polarex.Checkout, :t}}, {422, {Polarex.HTTPValidationError, :t}}],
      opts: opts
    })
  end

  @doc """
  Get Checkout Session

  Get a checkout session by ID.

  **Scopes**: `checkouts:read` `checkouts:write`
  """
  @spec checkouts_get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.Checkout.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def checkouts_get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.Checkouts, :checkouts_get},
      url: "/v1/checkouts/#{id}",
      method: :get,
      response: [
        {200, {Polarex.Checkout, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Checkout Sessions

  List checkout sessions.

  **Scopes**: `checkouts:read` `checkouts:write`

  ## Options

    * `organization_id`: Filter by organization ID.
    * `product_id`: Filter by product ID.
    * `external_product_id`: Filter by product external ID.
    * `customer_id`: Filter by customer ID.
    * `external_customer_id`: Filter by customer external ID.
    * `status`: Filter by checkout session status.
    * `query`: Filter by customer email.
    * `created_after`: Only include checkout sessions created after this date.
    * `created_before`: Only include checkout sessions created before this date.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec checkouts_list(opts :: keyword) ::
          {:ok, Polarex.ListResourceCheckout.t()} | {:error, Polarex.HTTPValidationError.t()}
  def checkouts_list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      Keyword.take(opts, [
        :created_after,
        :created_before,
        :customer_id,
        :external_customer_id,
        :external_product_id,
        :limit,
        :organization_id,
        :page,
        :product_id,
        :query,
        :sorting,
        :status
      ])

    client.request(%{
      args: [],
      call: {Polarex.Checkouts, :checkouts_list},
      url: "/v1/checkouts/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceCheckout, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Checkout Session

  Update a checkout session.

  **Scopes**: `checkouts:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec checkouts_update(id :: String.t(), body :: Polarex.CheckoutUpdate.t(), opts :: keyword) ::
          {:ok, Polarex.Checkout.t()}
          | {:error,
             Polarex.AlreadyActiveSubscriptionError.t()
             | Polarex.DiscountRedemptionLimitReached.t()
             | Polarex.HTTPValidationError.t()
             | Polarex.NotOpenCheckout.t()
             | Polarex.NotPermitted.t()
             | Polarex.PaymentNotReady.t()
             | Polarex.ResourceNotFound.t()
             | Polarex.TrialAlreadyRedeemed.t()}
  def checkouts_update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.Checkouts, :checkouts_update},
      url: "/v1/checkouts/#{id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.CheckoutUpdate, :t}}],
      response: [
        {200, {Polarex.Checkout, :t}},
        {403,
         {:union,
          [
            {Polarex.AlreadyActiveSubscriptionError, :t},
            {Polarex.DiscountRedemptionLimitReached, :t},
            {Polarex.NotOpenCheckout, :t},
            {Polarex.NotPermitted, :t},
            {Polarex.PaymentNotReady, :t},
            {Polarex.TrialAlreadyRedeemed, :t}
          ]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
