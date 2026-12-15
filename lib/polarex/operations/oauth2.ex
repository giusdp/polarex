defmodule Polarex.Oauth2 do
  @moduledoc """
  Provides API endpoints related to oauth2
  """

  @default_client Polarex.Support.Client

  @doc """
  Authorize
  """
  @spec authorize(opts :: keyword) ::
          {:ok, Polarex.AuthorizeResponseOrganization.t() | Polarex.AuthorizeResponseUser.t()}
          | {:error, Polarex.Error.t()}
  def authorize(opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [],
      call: {Polarex.Oauth2, :authorize},
      url: "/v1/oauth2/authorize",
      method: :get,
      response: [
        {200,
         {:union,
          [{Polarex.AuthorizeResponseOrganization, :t}, {Polarex.AuthorizeResponseUser, :t}]}}
      ],
      opts: opts
    })
  end

  @doc """
  Introspect Token

  Get information about an access token.

  ## Request Body

  **Content Types**: `application/x-www-form-urlencoded`
  """
  @spec introspect_token(body :: Polarex.IntrospectTokenRequest.t(), opts :: keyword) ::
          {:ok, Polarex.IntrospectTokenResponse.t()} | {:error, Polarex.Error.t()}
  def introspect_token(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.Oauth2, :introspect_token},
      url: "/v1/oauth2/introspect",
      body: body,
      method: :post,
      request: [{"application/x-www-form-urlencoded", {Polarex.IntrospectTokenRequest, :t}}],
      response: [{200, {Polarex.IntrospectTokenResponse, :t}}],
      opts: opts
    })
  end

  @doc """
  Request Token

  Request an access token using a valid grant.

  ## Request Body

  **Content Types**: `application/x-www-form-urlencoded`
  """
  @spec request_token(
          body ::
            Polarex.AuthorizationCodeTokenRequest.t()
            | Polarex.RefreshTokenRequest.t()
            | Polarex.WebTokenRequest.t(),
          opts :: keyword
        ) :: {:ok, Polarex.TokenResponse.t()} | {:error, Polarex.Error.t()}
  def request_token(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.Oauth2, :request_token},
      url: "/v1/oauth2/token",
      body: body,
      method: :post,
      request: [
        {"application/x-www-form-urlencoded",
         {:union,
          [
            {Polarex.AuthorizationCodeTokenRequest, :t},
            {Polarex.RefreshTokenRequest, :t},
            {Polarex.WebTokenRequest, :t}
          ]}}
      ],
      response: [{200, {Polarex.TokenResponse, :t}}],
      opts: opts
    })
  end

  @doc """
  Revoke Token

  Revoke an access token or a refresh token.

  ## Request Body

  **Content Types**: `application/x-www-form-urlencoded`
  """
  @spec revoke_token(body :: Polarex.RevokeTokenRequest.t(), opts :: keyword) ::
          {:ok, map} | {:error, Polarex.Error.t()}
  def revoke_token(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.Oauth2, :revoke_token},
      url: "/v1/oauth2/revoke",
      body: body,
      method: :post,
      request: [{"application/x-www-form-urlencoded", {Polarex.RevokeTokenRequest, :t}}],
      response: [{200, :map}],
      opts: opts
    })
  end

  @doc """
  Get User Info

  Get information about the authenticated user.
  """
  @spec userinfo(opts :: keyword) ::
          {:ok, Polarex.UserInfoOrganization.t() | Polarex.UserInfoUser.t()}
          | {:error, Polarex.Error.t()}
  def userinfo(opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [],
      call: {Polarex.Oauth2, :userinfo},
      url: "/v1/oauth2/userinfo",
      method: :get,
      response: [
        {200, {:union, [{Polarex.UserInfoOrganization, :t}, {Polarex.UserInfoUser, :t}]}}
      ],
      opts: opts
    })
  end
end
