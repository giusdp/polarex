defmodule Polarex.PlatformWebhooks do
  @moduledoc """
  Provides API endpoints related to platform webhooks
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Endpoint

  Subscribe to events from all organizations managed by this platform.

  Save the signing secret. You can only retrieve it when creating the endpoint or rotating the secret.

  **Scopes**: `platform:webhooks:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create_endpoint(body :: Polarex.PlatformWebhookEndpointCreate.t(), opts :: keyword) ::
          {:ok, Polarex.PlatformWebhookEndpointWithSecret.t()} | {:error, Polarex.Error.t()}
  def create_endpoint(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.PlatformWebhooks, :create_endpoint},
      url: "/v1/platforms/webhooks/endpoints",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.PlatformWebhookEndpointCreate, :t}}],
      response: [
        {201, {Polarex.PlatformWebhookEndpointWithSecret, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Endpoint

  Delete a platform webhook endpoint.

  **Scopes**: `platform:webhooks:write`
  """
  @spec delete_endpoint(id :: String.t(), opts :: keyword) ::
          {:ok, nil} | {:error, Polarex.Error.t()}
  def delete_endpoint(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.PlatformWebhooks, :delete_endpoint},
      url: "/v1/platforms/webhooks/endpoints/#{id}",
      method: :delete,
      response: [
        {204, :null},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Endpoint

  Get a platform webhook endpoint by ID.

  **Scopes**: `platform:webhooks:read` `platform:webhooks:write`
  """
  @spec get_endpoint(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.PlatformWebhookEndpoint.t()} | {:error, Polarex.Error.t()}
  def get_endpoint(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.PlatformWebhooks, :get_endpoint},
      url: "/v1/platforms/webhooks/endpoints/#{id}",
      method: :get,
      response: [
        {200, {Polarex.PlatformWebhookEndpoint, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Deliveries

  List delivery attempts to platform-owned endpoints.

  **Scopes**: `platform:webhooks:read` `platform:webhooks:write`

  ## Options

    * `endpoint_id`: Filter by webhook endpoint ID.
    * `start_timestamp`: Filter deliveries after this timestamp.
    * `end_timestamp`: Filter deliveries before this timestamp.
    * `succeeded`: Filter by delivery success status.
    * `query`: Query to filter webhook deliveries.
    * `http_code_class`: Filter by HTTP response code class (2xx, 3xx, 4xx, 5xx).
    * `event_type`: Filter by webhook event type.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec list_deliveries(opts :: keyword) ::
          {:ok, Polarex.ListResourceWebhookDelivery.t()} | {:error, Polarex.Error.t()}
  def list_deliveries(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      Keyword.take(opts, [
        :end_timestamp,
        :endpoint_id,
        :event_type,
        :http_code_class,
        :limit,
        :page,
        :query,
        :start_timestamp,
        :succeeded
      ])

    client.request(%{
      args: [],
      call: {Polarex.PlatformWebhooks, :list_deliveries},
      url: "/v1/platforms/webhooks/deliveries",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceWebhookDelivery, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Endpoints

  List webhook endpoints owned by the platform.

  **Scopes**: `platform:webhooks:read` `platform:webhooks:write`

  ## Options

    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec list_endpoints(opts :: keyword) ::
          {:ok, Polarex.ListResourcePlatformWebhookEndpoint.t()} | {:error, Polarex.Error.t()}
  def list_endpoints(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :page])

    client.request(%{
      args: [],
      call: {Polarex.PlatformWebhooks, :list_endpoints},
      url: "/v1/platforms/webhooks/endpoints",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourcePlatformWebhookEndpoint, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Redeliver Event

  Schedule a platform webhook event for redelivery.

  **Scopes**: `platform:webhooks:write`
  """
  @spec redeliver_event(id :: String.t(), opts :: keyword) ::
          {:ok, map} | {:error, Polarex.Error.t()}
  def redeliver_event(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.PlatformWebhooks, :redeliver_event},
      url: "/v1/platforms/webhooks/events/#{id}/redeliver",
      method: :post,
      response: [
        {202, :map},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Reset Endpoint Secret

  Rotate the signing secret for a platform webhook endpoint.

  **Scopes**: `platform:webhooks:write`
  """
  @spec reset_endpoint_secret(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.PlatformWebhookEndpointWithSecret.t()} | {:error, Polarex.Error.t()}
  def reset_endpoint_secret(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.PlatformWebhooks, :reset_endpoint_secret},
      url: "/v1/platforms/webhooks/endpoints/#{id}/secret",
      method: :patch,
      response: [
        {200, {Polarex.PlatformWebhookEndpointWithSecret, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Endpoint

  Update a platform webhook endpoint.

  **Scopes**: `platform:webhooks:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update_endpoint(
          id :: String.t(),
          body :: Polarex.PlatformWebhookEndpointUpdate.t(),
          opts :: keyword
        ) :: {:ok, Polarex.PlatformWebhookEndpoint.t()} | {:error, Polarex.Error.t()}
  def update_endpoint(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.PlatformWebhooks, :update_endpoint},
      url: "/v1/platforms/webhooks/endpoints/#{id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.PlatformWebhookEndpointUpdate, :t}}],
      response: [
        {200, {Polarex.PlatformWebhookEndpoint, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
