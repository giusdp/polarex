defmodule Polarex.CustomerMeters do
  @moduledoc """
  Provides API endpoints related to customer meters
  """

  @default_client Polarex.Support.Client

  @doc """
  Credit Customer Meter

  Manually grant credits on a customer meter.

  Returns the `meter.credited` event. The customer meter balance is updated
  before the response is returned, unless the meter is being updated
  concurrently, in which case it catches up shortly after.

  **Scopes**: `customers:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec customer_meters_credits(
          body ::
            Polarex.CustomerMeterCreditsExternalIDCreate.t()
            | Polarex.CustomerMeterCreditsIDCreate.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.MeterCreditEvent.t()}
          | {:error,
             Polarex.AmbiguousExternalCustomerID.t()
             | Polarex.CustomerMeterCreditExternalIDConflict.t()
             | Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()}
  def customer_meters_credits(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerMeters, :customer_meters_credits},
      url: "/v1/customer-meters/credits",
      body: body,
      method: :post,
      request: [
        {"application/json",
         {:union,
          [
            {Polarex.CustomerMeterCreditsExternalIDCreate, :t},
            {Polarex.CustomerMeterCreditsIDCreate, :t}
          ]}}
      ],
      response: [
        {201, {Polarex.MeterCreditEvent, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {409,
         {:union,
          [
            {Polarex.AmbiguousExternalCustomerID, :t},
            {Polarex.CustomerMeterCreditExternalIDConflict, :t}
          ]}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Customer Meter

  Get a customer meter by ID.

  **Scopes**: `customer_meters:read`
  """
  @spec customer_meters_get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerMeter.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def customer_meters_get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerMeters, :customer_meters_get},
      url: "/v1/customer-meters/#{id}",
      method: :get,
      response: [
        {200, {Polarex.CustomerMeter, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Customer Meters

  List customer meters.

  **Scopes**: `customer_meters:read`

  ## Options

    * `organization_id`: Filter by organization ID.
    * `customer_id`: Filter by customer ID.
    * `external_customer_id`: Filter by external customer ID.
    * `meter_id`: Filter by meter ID.
    * `external_meter_id`: Filter by meter external ID.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec customer_meters_list(opts :: keyword) ::
          {:ok, Polarex.ListResourceCustomerMeter.t()} | {:error, Polarex.HTTPValidationError.t()}
  def customer_meters_list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      Keyword.take(opts, [
        :customer_id,
        :external_customer_id,
        :external_meter_id,
        :limit,
        :meter_id,
        :organization_id,
        :page,
        :sorting
      ])

    client.request(%{
      args: [],
      call: {Polarex.CustomerMeters, :customer_meters_list},
      url: "/v1/customer-meters/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceCustomerMeter, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Reverse Customer Meter Credit

  Reverse a manual credit, removing the units the customer hasn't used yet.

  Works once per credit, within 7 days and in the current billing period.
  Returns a `meter.credited` event with negative units and
  `parent_id` set to the reversed credit.

  **Scopes**: `customers:write`
  """
  @spec customer_meters_reverse_credit(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.MeterCreditEvent.t()}
          | {:error,
             Polarex.CustomerMeterCreditNotReversible.t()
             | Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()
             | Polarex.ResourceNotFound.t()}
  def customer_meters_reverse_credit(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerMeters, :customer_meters_reverse_credit},
      url: "/v1/customer-meters/credits/#{id}/reverse",
      method: :post,
      response: [
        {201, {Polarex.MeterCreditEvent, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.CustomerMeterCreditNotReversible, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Customer Meter

  Get a meter by ID for the authenticated customer.

  **Scopes**: `customer_portal:read` `customer_portal:write`
  """
  @spec customer_portal_customer_meters_get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerCustomerMeter.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def customer_portal_customer_meters_get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerMeters, :customer_portal_customer_meters_get},
      url: "/v1/customer-portal/meters/#{id}",
      method: :get,
      response: [
        {200, {Polarex.CustomerCustomerMeter, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Meters

  List meters of the authenticated customer.

  **Scopes**: `customer_portal:read` `customer_portal:write`

  ## Options

    * `meter_id`: Filter by meter ID.
    * `query`: Filter by meter name.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec customer_portal_customer_meters_list(opts :: keyword) ::
          {:ok, Polarex.ListResourceCustomerCustomerMeter.t()}
          | {:error, Polarex.HTTPValidationError.t()}
  def customer_portal_customer_meters_list(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :meter_id, :page, :query, :sorting])

    client.request(%{
      args: [],
      call: {Polarex.CustomerMeters, :customer_portal_customer_meters_list},
      url: "/v1/customer-portal/meters/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceCustomerCustomerMeter, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
