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
  @spec benefit_grants_create(
          body :: Polarex.BenefitGrantCreate.t() | Polarex.BenefitGrantCreateExternal.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.BenefitGrant.t()}
          | {:error, Polarex.BenefitGrantAlreadyExists.t() | Polarex.HTTPValidationError.t()}
  def benefit_grants_create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.BenefitGrants, :benefit_grants_create},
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
  @spec benefit_grants_list(opts :: keyword) ::
          {:ok, Polarex.ListResourceBenefitGrant.t()} | {:error, Polarex.HTTPValidationError.t()}
  def benefit_grants_list(opts \\ []) do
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
      call: {Polarex.BenefitGrants, :benefit_grants_list},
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
  @spec benefit_grants_revoke(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.BenefitGrant.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def benefit_grants_revoke(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.BenefitGrants, :benefit_grants_revoke},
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
  @spec benefit_grants_update(
          id :: String.t(),
          body :: Polarex.BenefitGrantUpdate.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.BenefitGrant.t()}
          | {:error,
             Polarex.BenefitGrantAlreadyExists.t()
             | Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()
             | Polarex.ResourceNotFound.t()}
  def benefit_grants_update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.BenefitGrants, :benefit_grants_update},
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

  @doc """
  Get Benefit Grant

  Get a benefit grant by ID for the authenticated customer.

  **Scopes**: `customer_portal:read` `customer_portal:write`
  """
  @spec customer_portal_benefit_grants_get(id :: String.t(), opts :: keyword) ::
          {:ok,
           Polarex.CustomerBenefitGrantCustom.t()
           | Polarex.CustomerBenefitGrantDiscord.t()
           | Polarex.CustomerBenefitGrantDownloadables.t()
           | Polarex.CustomerBenefitGrantFeatureFlag.t()
           | Polarex.CustomerBenefitGrantGitHubRepository.t()
           | Polarex.CustomerBenefitGrantLicenseKeys.t()
           | Polarex.CustomerBenefitGrantMeterCredit.t()
           | Polarex.CustomerBenefitGrantSlackSharedChannel.t()}
          | {:error, Polarex.HTTPValidationError.t() | Polarex.ResourceNotFound.t()}
  def customer_portal_benefit_grants_get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.BenefitGrants, :customer_portal_benefit_grants_get},
      url: "/v1/customer-portal/benefit-grants/#{id}",
      method: :get,
      response: [
        {200,
         {:union,
          [
            {Polarex.CustomerBenefitGrantCustom, :t},
            {Polarex.CustomerBenefitGrantDiscord, :t},
            {Polarex.CustomerBenefitGrantDownloadables, :t},
            {Polarex.CustomerBenefitGrantFeatureFlag, :t},
            {Polarex.CustomerBenefitGrantGitHubRepository, :t},
            {Polarex.CustomerBenefitGrantLicenseKeys, :t},
            {Polarex.CustomerBenefitGrantMeterCredit, :t},
            {Polarex.CustomerBenefitGrantSlackSharedChannel, :t}
          ]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Benefit Grants

  List benefits grants of the authenticated customer.

  **Scopes**: `customer_portal:read` `customer_portal:write`

  ## Options

    * `query`: Filter by benefit description.
    * `type`: Filter by benefit type.
    * `benefit_id`: Filter by benefit ID.
    * `checkout_id`: Filter by checkout ID.
    * `order_id`: Filter by order ID.
    * `subscription_id`: Filter by subscription ID.
    * `member_id`: Filter by member ID.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec customer_portal_benefit_grants_list(opts :: keyword) ::
          {:ok, Polarex.ListResourceCustomerBenefitGrant.t()}
          | {:error, Polarex.HTTPValidationError.t()}
  def customer_portal_benefit_grants_list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      Keyword.take(opts, [
        :benefit_id,
        :checkout_id,
        :limit,
        :member_id,
        :order_id,
        :page,
        :query,
        :sorting,
        :subscription_id,
        :type
      ])

    client.request(%{
      args: [],
      call: {Polarex.BenefitGrants, :customer_portal_benefit_grants_list},
      url: "/v1/customer-portal/benefit-grants/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceCustomerBenefitGrant, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Benefit Grant

  Update a benefit grant for the authenticated customer.

  **Scopes**: `customer_portal:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec customer_portal_benefit_grants_update(
          id :: String.t(),
          body ::
            Polarex.CustomerBenefitGrantCustomUpdate.t()
            | Polarex.CustomerBenefitGrantDiscordUpdate.t()
            | Polarex.CustomerBenefitGrantDownloadablesUpdate.t()
            | Polarex.CustomerBenefitGrantFeatureFlagUpdate.t()
            | Polarex.CustomerBenefitGrantGitHubRepositoryUpdate.t()
            | Polarex.CustomerBenefitGrantLicenseKeysUpdate.t()
            | Polarex.CustomerBenefitGrantMeterCreditUpdate.t()
            | Polarex.CustomerBenefitGrantSlackSharedChannelUpdate.t(),
          opts :: keyword
        ) ::
          {:ok,
           Polarex.CustomerBenefitGrantCustom.t()
           | Polarex.CustomerBenefitGrantDiscord.t()
           | Polarex.CustomerBenefitGrantDownloadables.t()
           | Polarex.CustomerBenefitGrantFeatureFlag.t()
           | Polarex.CustomerBenefitGrantGitHubRepository.t()
           | Polarex.CustomerBenefitGrantLicenseKeys.t()
           | Polarex.CustomerBenefitGrantMeterCredit.t()
           | Polarex.CustomerBenefitGrantSlackSharedChannel.t()}
          | {:error,
             Polarex.HTTPValidationError.t()
             | Polarex.NotPermitted.t()
             | Polarex.ResourceNotFound.t()}
  def customer_portal_benefit_grants_update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.BenefitGrants, :customer_portal_benefit_grants_update},
      url: "/v1/customer-portal/benefit-grants/#{id}",
      body: body,
      method: :patch,
      request: [
        {"application/json",
         {:union,
          [
            {Polarex.CustomerBenefitGrantCustomUpdate, :t},
            {Polarex.CustomerBenefitGrantDiscordUpdate, :t},
            {Polarex.CustomerBenefitGrantDownloadablesUpdate, :t},
            {Polarex.CustomerBenefitGrantFeatureFlagUpdate, :t},
            {Polarex.CustomerBenefitGrantGitHubRepositoryUpdate, :t},
            {Polarex.CustomerBenefitGrantLicenseKeysUpdate, :t},
            {Polarex.CustomerBenefitGrantMeterCreditUpdate, :t},
            {Polarex.CustomerBenefitGrantSlackSharedChannelUpdate, :t}
          ]}}
      ],
      response: [
        {200,
         {:union,
          [
            {Polarex.CustomerBenefitGrantCustom, :t},
            {Polarex.CustomerBenefitGrantDiscord, :t},
            {Polarex.CustomerBenefitGrantDownloadables, :t},
            {Polarex.CustomerBenefitGrantFeatureFlag, :t},
            {Polarex.CustomerBenefitGrantGitHubRepository, :t},
            {Polarex.CustomerBenefitGrantLicenseKeys, :t},
            {Polarex.CustomerBenefitGrantMeterCredit, :t},
            {Polarex.CustomerBenefitGrantSlackSharedChannel, :t}
          ]}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
