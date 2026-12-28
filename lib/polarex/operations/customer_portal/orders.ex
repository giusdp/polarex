defmodule Polarex.CustomerPortal.Orders do
  @moduledoc """
  Provides API endpoints related to customer portal/orders
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Order

  Prepare a draft order for the first paid period of an ended trial.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create(body :: Polarex.CustomerOrderCreate.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerOrder.t()} | {:error, Polarex.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerPortal.Orders, :create},
      url: "/v1/customer-portal/orders/",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.CustomerOrderCreate, :t}}],
      response: [
        {201, {Polarex.CustomerOrder, :t}},
        {403, {Polarex.PaymentNotReady, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Generate Order Invoice

  Trigger generation of an order's invoice.
  """
  @spec generate_invoice(id :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, Polarex.Error.t()}
  def generate_invoice(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerPortal.Orders, :generate_invoice},
      url: "/v1/customer-portal/orders/#{id}/invoice",
      method: :post,
      response: [
        {202, :map},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.OrderNotEligibleForInvoice, :t}},
        {422, {Polarex.MissingInvoiceBillingDetails, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Order

  Get an order. Payment recovery tokens return only the amount, currency and payment status.
  """
  @spec get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerOrder.t() | Polarex.PaymentRecoveryOrder.t()}
          | {:error, Polarex.Error.t()}
  def get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerPortal.Orders, :get},
      url: "/v1/customer-portal/orders/#{id}",
      method: :get,
      response: [
        {200, {:union, [{Polarex.CustomerOrder, :t}, {Polarex.PaymentRecoveryOrder, :t}]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Order Invoice

  Get an order's invoice data.
  """
  @spec invoice(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerOrderInvoice.t()} | {:error, Polarex.Error.t()}
  def invoice(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerPortal.Orders, :invoice},
      url: "/v1/customer-portal/orders/#{id}/invoice",
      method: :get,
      response: [
        {200, {Polarex.CustomerOrderInvoice, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Orders

  List orders of the authenticated customer.

  ## Options

    * `product_id`: Filter by product ID.
    * `product_billing_type`: Filter by product billing type. `recurring` will filter data corresponding to subscriptions creations or renewals. `one_time` will filter data corresponding to one-time purchases.
    * `subscription_id`: Filter by subscription ID.
    * `query`: Search by product or organization name.
    * `status`: Filter by order status.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec list(opts :: keyword) ::
          {:ok, Polarex.ListResourceCustomerOrder.t()} | {:error, Polarex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      Keyword.take(opts, [
        :limit,
        :page,
        :product_billing_type,
        :product_id,
        :query,
        :sorting,
        :status,
        :subscription_id
      ])

    client.request(%{
      args: [],
      call: {Polarex.CustomerPortal.Orders, :list},
      url: "/v1/customer-portal/orders/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceCustomerOrder, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Pay Order

  Submit payment for asynchronous settlement.

  A payment recovery token accepts only a replacement shared_payment_token_id
  and returns the same limited fields as the recovery order lookup.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec pay(
          id :: String.t(),
          body ::
            Polarex.CustomerOrderPayConfirmationToken.t()
            | Polarex.CustomerOrderPayPaymentMethod.t()
            | Polarex.CustomerOrderPaySharedPaymentToken.t()
            | Polarex.CustomerOrderPayWithoutCredentials.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.CustomerOrder.t() | Polarex.PaymentRecoveryOrder.t()}
          | {:error, Polarex.Error.t()}
  def pay(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.CustomerPortal.Orders, :pay},
      url: "/v1/customer-portal/orders/#{id}/pay",
      body: body,
      method: :patch,
      request: [
        {"application/json",
         {:union,
          [
            {Polarex.CustomerOrderPayConfirmationToken, :t},
            {Polarex.CustomerOrderPayPaymentMethod, :t},
            {Polarex.CustomerOrderPaySharedPaymentToken, :t},
            {Polarex.CustomerOrderPayWithoutCredentials, :t}
          ]}}
      ],
      response: [
        {202, {:union, [{Polarex.CustomerOrder, :t}, {Polarex.PaymentRecoveryOrder, :t}]}},
        {402, {Polarex.PaymentError, :t}},
        {403, {Polarex.PaymentNotReady, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409,
         {:union,
          [{Polarex.OrderNotEligibleForRetry, :t}, {Polarex.PaymentAlreadyInProgress, :t}]}},
        {422, {Polarex.HTTPValidationError, :t}},
        {429, {Polarex.ManualRetryLimitExceeded, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Order Receipt

  Get a presigned URL to download an order's receipt PDF.
  """
  @spec receipt(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerOrderReceipt.t()} | {:error, Polarex.Error.t()}
  def receipt(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerPortal.Orders, :receipt},
      url: "/v1/customer-portal/orders/#{id}/receipt",
      method: :get,
      response: [
        {200, {Polarex.CustomerOrderReceipt, :t}},
        {202, :null},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Order

  Update an order for the authenticated customer.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(id :: String.t(), body :: Polarex.CustomerOrderUpdate.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerOrder.t()} | {:error, Polarex.Error.t()}
  def update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.CustomerPortal.Orders, :update},
      url: "/v1/customer-portal/orders/#{id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.CustomerOrderUpdate, :t}}],
      response: [
        {200, {Polarex.CustomerOrder, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
