defmodule Polarex.Organizations do
  @moduledoc """
  Provides API endpoints related to organizations
  """

  @default_client Polarex.Support.Client

  @doc """
  Get Organization

  Get a customer portal's organization by slug.
  """
  @spec customer_portal_organizations_get(slug :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerOrganizationData.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def customer_portal_organizations_get(slug, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [slug: slug],
      call: {Polarex.Organizations, :customer_portal_organizations_get},
      url: "/v1/customer-portal/organizations/#{slug}",
      method: :get,
      response: [
        {200, {Polarex.CustomerOrganizationData, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Add Organization Embed Hosts

  Allow hosts to embed an organization's checkout.

  Hosts already on the list are left as they are.

  **Scopes**: `organizations:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec organizations_add_embed_hosts(
          id :: String.t(),
          body :: Polarex.OrganizationEmbedHostsAdd.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.OrganizationEmbedHosts.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def organizations_add_embed_hosts(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.Organizations, :organizations_add_embed_hosts},
      url: "/v1/organizations/#{id}/embed-hosts",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.OrganizationEmbedHostsAdd, :t}}],
      response: [
        {200, {Polarex.OrganizationEmbedHosts, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Create Organization

  Create an organization.

  **Scopes**: `organizations:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec organizations_create(body :: Polarex.OrganizationCreate.t(), opts :: keyword) ::
          {:ok, Polarex.Organization.t()}
          | {:error, Polarex.CannotCreateOrganizationError.t() | Polarex.HTTPValidationError.t()}
  def organizations_create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.Organizations, :organizations_create},
      url: "/v1/organizations/",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.OrganizationCreate, :t}}],
      response: [
        {201, {Polarex.Organization, :t}},
        {403, {Polarex.CannotCreateOrganizationError, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Organization

  Get an organization by ID.

  **Scopes**: `organizations:read` `organizations:write`
  """
  @spec organizations_get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.Organization.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def organizations_get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.Organizations, :organizations_get},
      url: "/v1/organizations/#{id}",
      method: :get,
      response: [
        {200, {Polarex.Organization, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Organizations

  List organizations.

  **Scopes**: `organizations:read` `organizations:write`

  ## Options

    * `slug`: Filter by slug.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec organizations_list(opts :: keyword) ::
          {:ok, Polarex.ListResourceOrganization.t()} | {:error, Polarex.HTTPValidationError.t()}
  def organizations_list(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :page, :slug, :sorting])

    client.request(%{
      args: [],
      call: {Polarex.Organizations, :organizations_list},
      url: "/v1/organizations/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceOrganization, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Organization Embed Hosts

  List the hosts allowed to embed an organization's checkout.

  **Scopes**: `organizations:read` `organizations:write`
  """
  @spec organizations_list_embed_hosts(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.OrganizationEmbedHosts.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def organizations_list_embed_hosts(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.Organizations, :organizations_list_embed_hosts},
      url: "/v1/organizations/#{id}/embed-hosts",
      method: :get,
      response: [
        {200, {Polarex.OrganizationEmbedHosts, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Remove Organization Embed Host

  Stop a host from embedding an organization's checkout.

  Embeds on that host stop working at once.

  **Scopes**: `organizations:write`

  ## Options

    * `host`: The host to remove, as written on the list.

  """
  @spec organizations_remove_embed_host(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.OrganizationEmbedHosts.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def organizations_remove_embed_host(id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:host])

    client.request(%{
      args: [id: id],
      call: {Polarex.Organizations, :organizations_remove_embed_host},
      url: "/v1/organizations/#{id}/embed-hosts",
      method: :delete,
      query: query,
      response: [
        {200, {Polarex.OrganizationEmbedHosts, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Organization

  Update an organization.

  **Scopes**: `organizations:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec organizations_update(
          id :: String.t(),
          body :: Polarex.OrganizationUpdate.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.Organization.t()}
          | {:error,
             Polarex.DisputeAutoAcceptNotEnabled.t()
             | Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()
             | Polarex.ResourceNotFound.t()
             | Polarex.SSOEnforcementRequiresConnection.t()
             | Polarex.SSORequiresVerifiedDomain.t()}
  def organizations_update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.Organizations, :organizations_update},
      url: "/v1/organizations/#{id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.OrganizationUpdate, :t}}],
      response: [
        {200, {Polarex.Organization, :t}},
        {403, {:union, [{Polarex.DisputeAutoAcceptNotEnabled, :t}, {Polarex.NotPermitted, :t}]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409,
         {:union,
          [
            {Polarex.SSOEnforcementRequiresConnection, :t},
            {Polarex.SSORequiresVerifiedDomain, :t}
          ]}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
