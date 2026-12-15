defmodule Polarex.OrganizationDomains do
  @moduledoc """
  Provides API endpoints related to organization domains
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Organization Domain

  Add a domain to an organization, pending verification.

  Add a DNS TXT record with the returned `verification_record_name` and
  `verification_record_value`, then verify the domain.

  **Scopes**: `organizations:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec organization_domains_create(
          id :: String.t(),
          body :: Polarex.OrganizationDomainCreate.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.OrganizationDomain.t()}
          | {:error,
             Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()
             | Polarex.OrganizationDomainAlreadyExists.t()
             | Polarex.ResourceNotFound.t()}
  def organization_domains_create(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.OrganizationDomains, :organization_domains_create},
      url: "/v1/organizations/#{id}/domains/",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.OrganizationDomainCreate, :t}}],
      response: [
        {201, {Polarex.OrganizationDomain, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.OrganizationDomainAlreadyExists, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Organization Domain

  Remove a domain from an organization.

  Apple Pay and Google Pay stop on its hosts. The domain stays in the embed
  hosts.

  **Scopes**: `organizations:write`
  """
  @spec organization_domains_delete(domain_id :: String.t(), id :: String.t(), opts :: keyword) ::
          :ok
          | {:error,
             Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()
             | Polarex.OrganizationDomainRequiredBySSO.t()
             | Polarex.ResourceNotFound.t()}
  def organization_domains_delete(domain_id, id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [domain_id: domain_id, id: id],
      call: {Polarex.OrganizationDomains, :organization_domains_delete},
      url: "/v1/organizations/#{id}/domains/#{domain_id}",
      method: :delete,
      response: [
        {204, :null},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.OrganizationDomainRequiredBySSO, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Organization Domains

  List the domains of an organization, verified or pending.

  **Scopes**: `organizations:read` `organizations:write`

  ## Options

    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec organization_domains_list(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.ListResourceOrganizationDomain.t()}
          | {:error,
             Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()
             | Polarex.ResourceNotFound.t()}
  def organization_domains_list(id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :page])

    client.request(%{
      args: [id: id],
      call: {Polarex.OrganizationDomains, :organization_domains_list},
      url: "/v1/organizations/#{id}/domains/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceOrganizationDomain, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Verify Organization Domain

  Verify a domain by looking up its DNS TXT record.

  Adds the domain and its subdomains to the embed hosts. Once the organization
  can take payments, Apple Pay and Google Pay work on them. DNS changes can
  take a few minutes to propagate: retry on a 400. Verifying a verified domain
  returns it unchanged.

  **Scopes**: `organizations:write`
  """
  @spec organization_domains_verify(domain_id :: String.t(), id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.OrganizationDomain.t()}
          | {:error,
             Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()
             | Polarex.OrganizationDomainVerificationFailed.t()
             | Polarex.OrganizationDomainVerifiedElsewhere.t()
             | Polarex.ResourceNotFound.t()}
  def organization_domains_verify(domain_id, id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [domain_id: domain_id, id: id],
      call: {Polarex.OrganizationDomains, :organization_domains_verify},
      url: "/v1/organizations/#{id}/domains/#{domain_id}/verify",
      method: :post,
      response: [
        {200, {Polarex.OrganizationDomain, :t}},
        {400, {Polarex.OrganizationDomainVerificationFailed, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.OrganizationDomainVerifiedElsewhere, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
