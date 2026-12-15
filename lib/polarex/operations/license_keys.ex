defmodule Polarex.LicenseKeys do
  @moduledoc """
  Provides API endpoints related to license keys
  """

  @default_client Polarex.Support.Client

  @doc """
  Activate License Key

  Activate a license key instance.

  **Scopes**: `license_keys:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec activate(body :: Polarex.LicenseKeyActivate.t(), opts :: keyword) ::
          {:ok, Polarex.LicenseKeyActivationCreated.t()} | {:error, Polarex.Error.t()}
  def activate(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.LicenseKeys, :activate},
      url: "/v1/license-keys/activate",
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

  **Scopes**: `license_keys:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec deactivate(body :: Polarex.LicenseKeyDeactivate.t(), opts :: keyword) ::
          {:ok, nil} | {:error, Polarex.Error.t()}
  def deactivate(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.LicenseKeys, :deactivate},
      url: "/v1/license-keys/deactivate",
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

  **Scopes**: `license_keys:read` `license_keys:write`
  """
  @spec get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.LicenseKeyWithActivations.t()} | {:error, Polarex.Error.t()}
  def get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.LicenseKeys, :get},
      url: "/v1/license-keys/#{id}",
      method: :get,
      response: [
        {200, {Polarex.LicenseKeyWithActivations, :t}},
        {401, {Polarex.Unauthorized, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Activation

  Get a license key activation.

  **Scopes**: `license_keys:read` `license_keys:write`
  """
  @spec get_activation(id :: String.t(), activation_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.LicenseKeyActivationRead.t()} | {:error, Polarex.Error.t()}
  def get_activation(id, activation_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, activation_id: activation_id],
      call: {Polarex.LicenseKeys, :get_activation},
      url: "/v1/license-keys/#{id}/activations/#{activation_id}",
      method: :get,
      response: [
        {200, {Polarex.LicenseKeyActivationRead, :t}},
        {401, {Polarex.Unauthorized, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List License Keys

  Get license keys connected to the given organization & filters.

  **Scopes**: `license_keys:read` `license_keys:write`

  ## Options

    * `organization_id`: Filter by organization ID.
    * `benefit_id`: Filter by benefit ID.
    * `status`: Filter by license key status.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec list(opts :: keyword) ::
          {:ok, Polarex.ListResourceLicenseKeyRead.t()} | {:error, Polarex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:benefit_id, :limit, :organization_id, :page, :status])

    client.request(%{
      args: [],
      call: {Polarex.LicenseKeys, :list},
      url: "/v1/license-keys/",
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

  **Scopes**: `license_keys:write`
  """
  @spec rotate(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.RotatedLicenseKey.t()} | {:error, Polarex.Error.t()}
  def rotate(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.LicenseKeys, :rotate},
      url: "/v1/license-keys/#{id}/rotate",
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
  Update License Key

  Update a license key.

  **Scopes**: `license_keys:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(id :: String.t(), body :: Polarex.LicenseKeyUpdate.t(), opts :: keyword) ::
          {:ok, Polarex.LicenseKeyRead.t()} | {:error, Polarex.Error.t()}
  def update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.LicenseKeys, :update},
      url: "/v1/license-keys/#{id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.LicenseKeyUpdate, :t}}],
      response: [
        {200, {Polarex.LicenseKeyRead, :t}},
        {401, {Polarex.Unauthorized, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Validate License Key

  Validate a license key.

  **Scopes**: `license_keys:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec validate(body :: Polarex.LicenseKeyValidate.t(), opts :: keyword) ::
          {:ok, Polarex.ValidatedLicenseKey.t()} | {:error, Polarex.Error.t()}
  def validate(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.LicenseKeys, :validate},
      url: "/v1/license-keys/validate",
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
