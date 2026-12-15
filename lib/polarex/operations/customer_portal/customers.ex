defmodule Polarex.CustomerPortal.Customers do
  @moduledoc """
  Provides API endpoints related to customer portal/customers
  """

  @default_client Polarex.Support.Client

  @doc """
  Add Customer Payment Method

  Add a payment method to the authenticated customer.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec add_payment_method(body :: Polarex.CustomerPaymentMethodCreate.t(), opts :: keyword) ::
          {:ok,
           Polarex.CustomerPaymentMethodCreateRequiresActionResponse.t()
           | Polarex.CustomerPaymentMethodCreateSucceededResponse.t()}
          | {:error, Polarex.Error.t()}
  def add_payment_method(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerPortal.Customers, :add_payment_method},
      url: "/v1/customer-portal/customers/me/payment-methods",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.CustomerPaymentMethodCreate, :t}}],
      response: [
        {201,
         {:union,
          [
            {Polarex.CustomerPaymentMethodCreateRequiresActionResponse, :t},
            {Polarex.CustomerPaymentMethodCreateSucceededResponse, :t}
          ]}},
        {400, {Polarex.PaymentMethodSetupFailed, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Check Email Change Token

  Check if an email change verification token is still valid.

  ## Options

    * `token`

  """
  @spec check_email_update(opts :: keyword) :: {:ok, nil} | {:error, Polarex.Error.t()}
  def check_email_update(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:token])

    client.request(%{
      args: [],
      call: {Polarex.CustomerPortal.Customers, :check_email_update},
      url: "/v1/customer-portal/customers/me/email-update/check",
      method: :get,
      query: query,
      response: [{204, :null}, {401, :null}, {422, {Polarex.HTTPValidationError, :t}}],
      opts: opts
    })
  end

  @doc """
  Confirm Customer Payment Method

  Confirm a payment method for the authenticated customer.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec confirm_payment_method(body :: Polarex.CustomerPaymentMethodConfirm.t(), opts :: keyword) ::
          {:ok,
           Polarex.CustomerPaymentMethodCreateRequiresActionResponse.t()
           | Polarex.CustomerPaymentMethodCreateSucceededResponse.t()}
          | {:error, Polarex.Error.t()}
  def confirm_payment_method(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerPortal.Customers, :confirm_payment_method},
      url: "/v1/customer-portal/customers/me/payment-methods/confirm",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.CustomerPaymentMethodConfirm, :t}}],
      response: [
        {201,
         {:union,
          [
            {Polarex.CustomerPaymentMethodCreateRequiresActionResponse, :t},
            {Polarex.CustomerPaymentMethodCreateSucceededResponse, :t}
          ]}},
        {403, {Polarex.CustomerNotReady, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Customer Payment Method

  Delete a payment method from the authenticated customer.
  """
  @spec delete_payment_method(id :: String.t(), opts :: keyword) ::
          {:ok, nil} | {:error, Polarex.Error.t()}
  def delete_payment_method(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerPortal.Customers, :delete_payment_method},
      url: "/v1/customer-portal/customers/me/payment-methods/#{id}",
      method: :delete,
      response: [
        {204, :null},
        {400, {Polarex.PaymentMethodInUseByActiveSubscription, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Customer

  Get authenticated customer.

  **Scopes**: `customer_portal:read` `customer_portal:write`
  """
  @spec get(opts :: keyword) ::
          {:ok, Polarex.CustomerPortalCustomer.t()} | {:error, Polarex.Error.t()}
  def get(opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [],
      call: {Polarex.CustomerPortal.Customers, :get},
      url: "/v1/customer-portal/customers/me",
      method: :get,
      response: [{200, {Polarex.CustomerPortalCustomer, :t}}],
      opts: opts
    })
  end

  @doc """
  List Customer Payment Methods

  Get saved payment methods of the authenticated customer.

  ## Options

    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec list_payment_methods(opts :: keyword) ::
          {:ok, Polarex.ListResourceCustomerPaymentMethod.t()} | {:error, Polarex.Error.t()}
  def list_payment_methods(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :page])

    client.request(%{
      args: [],
      call: {Polarex.CustomerPortal.Customers, :list_payment_methods},
      url: "/v1/customer-portal/customers/me/payment-methods",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceCustomerPaymentMethod, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Request Email Change

  Request an email change for the authenticated customer.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec request_email_update(body :: Polarex.CustomerEmailUpdateRequest.t(), opts :: keyword) ::
          {:ok, map} | {:error, Polarex.Error.t()}
  def request_email_update(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerPortal.Customers, :request_email_update},
      url: "/v1/customer-portal/customers/me/email-update/request",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.CustomerEmailUpdateRequest, :t}}],
      response: [{202, :map}, {422, {Polarex.HTTPValidationError, :t}}],
      opts: opts
    })
  end

  @doc """
  Update Customer

  Update authenticated customer.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(body :: Polarex.CustomerPortalCustomerUpdate.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerPortalCustomer.t()} | {:error, Polarex.Error.t()}
  def update(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerPortal.Customers, :update},
      url: "/v1/customer-portal/customers/me",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.CustomerPortalCustomerUpdate, :t}}],
      response: [
        {200, {Polarex.CustomerPortalCustomer, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Verify Email Change

  Verify an email change using the token from the verification email.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec verify_email_update(body :: Polarex.CustomerEmailUpdateVerifyRequest.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerEmailUpdateVerifyResponse.t()} | {:error, Polarex.Error.t()}
  def verify_email_update(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerPortal.Customers, :verify_email_update},
      url: "/v1/customer-portal/customers/me/email-update/verify",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.CustomerEmailUpdateVerifyRequest, :t}}],
      response: [
        {200, {Polarex.CustomerEmailUpdateVerifyResponse, :t}},
        {401, :null},
        {422, :null}
      ],
      opts: opts
    })
  end
end
