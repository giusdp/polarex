defmodule Polarex.CustomerPortal.CustomerSession do
  @moduledoc """
  Provides API endpoints related to customer portal/customer session
  """

  @default_client Polarex.Support.Client

  @doc """
  Get Authenticated Portal User

  Get information about the currently authenticated portal user.

  **Scopes**: `customer_portal:read` `customer_portal:write`
  """
  @spec get_authenticated_user(opts :: keyword) ::
          {:ok, Polarex.PortalAuthenticatedUser.t()} | {:error, Polarex.Error.t()}
  def get_authenticated_user(opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [],
      call: {Polarex.CustomerPortal.CustomerSession, :get_authenticated_user},
      url: "/v1/customer-portal/customer-session/user",
      method: :get,
      response: [{200, {Polarex.PortalAuthenticatedUser, :t}}],
      opts: opts
    })
  end

  @doc """
  Introspect Customer Session

  Introspect the current session and return its information.

  **Scopes**: `customer_portal:read` `customer_portal:write`
  """
  @spec introspect(opts :: keyword) ::
          {:ok, Polarex.CustomerCustomerSession.t()} | {:error, Polarex.Error.t()}
  def introspect(opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [],
      call: {Polarex.CustomerPortal.CustomerSession, :introspect},
      url: "/v1/customer-portal/customer-session/introspect",
      method: :get,
      response: [{200, {Polarex.CustomerCustomerSession, :t}}],
      opts: opts
    })
  end
end
