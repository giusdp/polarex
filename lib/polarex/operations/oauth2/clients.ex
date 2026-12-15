defmodule Polarex.Oauth2.Clients do
  @moduledoc """
  Provides API endpoints related to oauth2/clients
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Client

  Create an OAuth2 client.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create(body :: Polarex.OAuth2ClientConfiguration.t(), opts :: keyword) ::
          {:ok, map} | {:error, Polarex.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.Oauth2.Clients, :create},
      url: "/v1/oauth2/register",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.OAuth2ClientConfiguration, :t}}],
      response: [{200, :map}, {422, {Polarex.HTTPValidationError, :t}}],
      opts: opts
    })
  end

  @doc """
  Delete Client

  Delete an OAuth2 client.
  """
  @spec delete(client_id :: String.t(), opts :: keyword) ::
          {:ok, nil} | {:error, Polarex.Error.t()}
  def delete(client_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [client_id: client_id],
      call: {Polarex.Oauth2.Clients, :delete},
      url: "/v1/oauth2/register/#{client_id}",
      method: :delete,
      response: [{204, :null}, {422, {Polarex.HTTPValidationError, :t}}],
      opts: opts
    })
  end

  @doc """
  Get Client

  Get an OAuth2 client by Client ID.
  """
  @spec get(client_id :: String.t(), opts :: keyword) :: {:ok, map} | {:error, Polarex.Error.t()}
  def get(client_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [client_id: client_id],
      call: {Polarex.Oauth2.Clients, :get},
      url: "/v1/oauth2/register/#{client_id}",
      method: :get,
      response: [{200, :map}, {422, {Polarex.HTTPValidationError, :t}}],
      opts: opts
    })
  end

  @doc """
  Update Client

  Update an OAuth2 client.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(
          client_id :: String.t(),
          body :: Polarex.OAuth2ClientConfigurationUpdate.t(),
          opts :: keyword
        ) :: {:ok, map} | {:error, Polarex.Error.t()}
  def update(client_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [client_id: client_id, body: body],
      call: {Polarex.Oauth2.Clients, :update},
      url: "/v1/oauth2/register/#{client_id}",
      body: body,
      method: :put,
      request: [{"application/json", {Polarex.OAuth2ClientConfigurationUpdate, :t}}],
      response: [{200, :map}, {422, {Polarex.HTTPValidationError, :t}}],
      opts: opts
    })
  end
end
