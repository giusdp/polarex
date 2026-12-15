defmodule Polarex.CustomerPortal.LicenseKeys do
  @moduledoc """
  Provides API endpoints related to customer portal/license keys
  """

  @default_client Polarex.Support.Client

  @doc """
  Activate License Key

  Activate a license key instance.

  > This endpoint doesn't require authentication and can be safely used on a public
  > client, like a desktop application or a mobile app.
  > If you plan to validate a license key on a server, use the `/v1/license-keys/activate`
  > endpoint instead.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec activate(body :: Polarex.LicenseKeyActivate.t(), opts :: keyword) ::
          {:ok, Polarex.LicenseKeyActivationCreated.t()} | {:error, Polarex.Error.t()}
  def activate(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerPortal.LicenseKeys, :activate},
      url: "/v1/customer-portal/license-keys/activate",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.LicenseKeyActivate, :t}}],
      response: [
        {200, {Polarex.LicenseKeyActivationCreated, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Deactivate License Key

  Deactivate a license key instance.

  > This endpoint doesn't require authentication and can be safely used on a public
  > client, like a desktop application or a mobile app.
  > If you plan to validate a license key on a server, use the `/v1/license-keys/deactivate`
  > endpoint instead.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec deactivate(body :: Polarex.LicenseKeyDeactivate.t(), opts :: keyword) ::
          {:ok, nil} | {:error, Polarex.Error.t()}
  def deactivate(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerPortal.LicenseKeys, :deactivate},
      url: "/v1/customer-portal/license-keys/deactivate",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.LicenseKeyDeactivate, :t}}],
      response: [
        {204, :null},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get License Key

  Get a license key.

  **Scopes**: `customer_portal:read` `customer_portal:write`
  """
  @spec get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.LicenseKeyWithActivations.t()} | {:error, Polarex.Error.t()}
  def get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerPortal.LicenseKeys, :get},
      url: "/v1/customer-portal/license-keys/#{id}",
      method: :get,
      response: [
        {200, {Polarex.LicenseKeyWithActivations, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List License Keys

  **Scopes**: `customer_portal:read` `customer_portal:write`

  ## Options

    * `benefit_id`: Filter by a specific benefit
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec list(opts :: keyword) ::
          {:ok, Polarex.ListResourceLicenseKeyRead.t()} | {:error, Polarex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:benefit_id, :limit, :page])

    client.request(%{
      args: [],
      call: {Polarex.CustomerPortal.LicenseKeys, :list},
      url: "/v1/customer-portal/license-keys/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceLicenseKeyRead, :t}},
        {401, {Polarex.Unauthorized, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Rotate License Key

  Rotate a license key.

  Generates a new key string for the same license key record. The previous
  key string immediately stops validating. Status, usage, limits, expiry,
  and activations are preserved.

  **Scopes**: `customer_portal:write`
  """
  @spec rotate(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.RotatedLicenseKey.t()} | {:error, Polarex.Error.t()}
  def rotate(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.CustomerPortal.LicenseKeys, :rotate},
      url: "/v1/customer-portal/license-keys/#{id}/rotate",
      method: :post,
      response: [
        {200, {Polarex.RotatedLicenseKey, :t}},
        {400, {Polarex.RotateNotPermitted, :t}},
        {401, {Polarex.Unauthorized, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Validate License Key

  Validate a license key.

  > This endpoint doesn't require authentication and can be safely used on a public
  > client, like a desktop application or a mobile app.
  > If you plan to validate a license key on a server, use the `/v1/license-keys/validate`
  > endpoint instead.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec validate(body :: Polarex.LicenseKeyValidate.t(), opts :: keyword) ::
          {:ok, Polarex.ValidatedLicenseKey.t()} | {:error, Polarex.Error.t()}
  def validate(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerPortal.LicenseKeys, :validate},
      url: "/v1/customer-portal/license-keys/validate",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.LicenseKeyValidate, :t}}],
      response: [
        {200, {Polarex.ValidatedLicenseKey, :t}},
        {400, {Polarex.BadRequest, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
