defmodule Polarex.BenefitGrants do
  @moduledoc """
  Provides API endpoints related to benefit grants
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Benefit Grant

  Manually grant a benefit to a customer or one of their members.

  Use either Polar IDs for every reference or external IDs for every reference.
  Fulfillment is asynchronous: the returned grant may not yet be granted.
  Meter-credit benefits cannot be granted manually.

  **Scopes**: `benefits:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create(
          body :: Polarex.BenefitGrantCreate.t() | Polarex.BenefitGrantCreateExternal.t(),
          opts :: keyword
        ) :: {:ok, Polarex.BenefitGrant.t()} | {:error, Polarex.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.BenefitGrants, :create},
      url: "/v1/benefit-grants/",
      body: body,
      method: :post,
      request: [
        {"application/json",
         {:union, [{Polarex.BenefitGrantCreate, :t}, {Polarex.BenefitGrantCreateExternal, :t}]}}
      ],
      response: [
        {201, {Polarex.BenefitGrant, :t}},
        {409, {Polarex.BenefitGrantAlreadyExists, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Benefit Grants

  List benefit grants across all benefits accessible to the authenticated subject.

  **Scopes**: `benefits:read` `benefits:write`

  ## Options

    * `organization_id`: Filter by organization ID.
    * `customer_id`: Filter by customer ID.
    * `external_customer_id`: Filter by customer external ID.
    * `benefit_id`: Filter by benefit ID.
    * `external_benefit_id`: Filter by benefit external ID.
    * `member_id`: Filter by member ID.
    * `external_member_id`: Filter by member external ID.
    * `is_granted`: Filter by granted status. If `true`, only granted benefits will be returned. If `false`, only revoked benefits will be returned. 
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec list(opts :: keyword) ::
          {:ok, Polarex.ListResourceBenefitGrant.t()} | {:error, Polarex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      Keyword.take(opts, [
        :benefit_id,
        :customer_id,
        :external_benefit_id,
        :external_customer_id,
        :external_member_id,
        :is_granted,
        :limit,
        :member_id,
        :organization_id,
        :page,
        :sorting
      ])

    client.request(%{
      args: [],
      call: {Polarex.BenefitGrants, :list},
      url: "/v1/benefit-grants/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceBenefitGrant, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Revoke Benefit Grant

  Manually revoke a benefit grant, including grants from purchases.

  Revocation is asynchronous. Once manually revoked, this grant cannot be
  reactivated by renewal or fulfillment retries. Other grants may still
  provide access to the benefit. To undo a manual revocation, update the grant.
  Repeating this request is safe.

  **Scopes**: `benefits:write`
  """
  @spec revoke(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.BenefitGrant.t()} | {:error, Polarex.Error.t()}
  def revoke(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.BenefitGrants, :revoke},
      url: "/v1/benefit-grants/#{id}",
      method: :delete,
      response: [
        {200, {Polarex.BenefitGrant, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Benefit Grant

  Undo a manual revocation by setting `manually_revoked_at` to `None`.

  The grant keeps its original recipient and purchase, if any.
  Fulfillment is asynchronous. Repeating this request is safe.
  A purchase-scoped benefit is re-granted if the purchase still provides access.

  **Scopes**: `benefits:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(id :: String.t(), body :: Polarex.BenefitGrantUpdate.t(), opts :: keyword) ::
          {:ok, Polarex.BenefitGrant.t()} | {:error, Polarex.Error.t()}
  def update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.BenefitGrants, :update},
      url: "/v1/benefit-grants/#{id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.BenefitGrantUpdate, :t}}],
      response: [
        {200, {Polarex.BenefitGrant, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.BenefitGrantAlreadyExists, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
