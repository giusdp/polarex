defmodule Polarex.Benefits do
  @moduledoc """
  Provides API endpoints related to benefits
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Benefit

  Create a benefit, for example license keys, file downloads or Discord access.

  **Scopes**: `benefits:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create(
          body ::
            Polarex.BenefitCustomCreate.t()
            | Polarex.BenefitDiscordCreate.t()
            | Polarex.BenefitDownloadablesCreate.t()
            | Polarex.BenefitFeatureFlagCreate.t()
            | Polarex.BenefitGitHubRepositoryCreate.t()
            | Polarex.BenefitLicenseKeysCreate.t()
            | Polarex.BenefitMeterCreditCreate.t()
            | Polarex.BenefitSlackSharedChannelCreate.t(),
          opts :: keyword
        ) ::
          {:ok,
           Polarex.BenefitCustom.t()
           | Polarex.BenefitDiscord.t()
           | Polarex.BenefitDownloadables.t()
           | Polarex.BenefitFeatureFlag.t()
           | Polarex.BenefitGitHubRepository.t()
           | Polarex.BenefitLicenseKeys.t()
           | Polarex.BenefitMeterCredit.t()
           | Polarex.BenefitSlackSharedChannel.t()}
          | {:error, Polarex.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.Benefits, :create},
      url: "/v1/benefits/",
      body: body,
      method: :post,
      request: [
        {"application/json",
         {:union,
          [
            {Polarex.BenefitCustomCreate, :t},
            {Polarex.BenefitDiscordCreate, :t},
            {Polarex.BenefitDownloadablesCreate, :t},
            {Polarex.BenefitFeatureFlagCreate, :t},
            {Polarex.BenefitGitHubRepositoryCreate, :t},
            {Polarex.BenefitLicenseKeysCreate, :t},
            {Polarex.BenefitMeterCreditCreate, :t},
            {Polarex.BenefitSlackSharedChannelCreate, :t}
          ]}}
      ],
      response: [
        {201,
         {:union,
          [
            {Polarex.BenefitCustom, :t},
            {Polarex.BenefitDiscord, :t},
            {Polarex.BenefitDownloadables, :t},
            {Polarex.BenefitFeatureFlag, :t},
            {Polarex.BenefitGitHubRepository, :t},
            {Polarex.BenefitLicenseKeys, :t},
            {Polarex.BenefitMeterCredit, :t},
            {Polarex.BenefitSlackSharedChannel, :t}
          ]}},
        {403, {Polarex.NotPermitted, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Benefit

  Delete a benefit.

  > [!WARNING]
  > Every grants associated with the benefit will be revoked.
  > Users will lose access to the benefit.

  **Scopes**: `benefits:write`
  """
  @spec delete(id :: String.t(), opts :: keyword) :: {:ok, nil} | {:error, Polarex.Error.t()}
  def delete(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.Benefits, :delete},
      url: "/v1/benefits/#{id}",
      method: :delete,
      response: [
        {204, :null},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Benefit Files

  List the downloadable files for a benefit with their download statistics.

  **Scopes**: `benefits:read` `benefits:write`

  ## Options

    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec files(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.ListResourceBenefitDownloadableFile.t()} | {:error, Polarex.Error.t()}
  def files(id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :page])

    client.request(%{
      args: [id: id],
      call: {Polarex.Benefits, :files},
      url: "/v1/benefits/#{id}/files",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceBenefitDownloadableFile, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Benefit

  Get a benefit by ID.

  **Scopes**: `benefits:read` `benefits:write`
  """
  @spec get(id :: String.t(), opts :: keyword) ::
          {:ok,
           Polarex.BenefitCustom.t()
           | Polarex.BenefitDiscord.t()
           | Polarex.BenefitDownloadables.t()
           | Polarex.BenefitFeatureFlag.t()
           | Polarex.BenefitGitHubRepository.t()
           | Polarex.BenefitLicenseKeys.t()
           | Polarex.BenefitMeterCredit.t()
           | Polarex.BenefitSlackSharedChannel.t()}
          | {:error, Polarex.Error.t()}
  def get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.Benefits, :get},
      url: "/v1/benefits/#{id}",
      method: :get,
      response: [
        {200,
         {:union,
          [
            {Polarex.BenefitCustom, :t},
            {Polarex.BenefitDiscord, :t},
            {Polarex.BenefitDownloadables, :t},
            {Polarex.BenefitFeatureFlag, :t},
            {Polarex.BenefitGitHubRepository, :t},
            {Polarex.BenefitLicenseKeys, :t},
            {Polarex.BenefitMeterCredit, :t},
            {Polarex.BenefitSlackSharedChannel, :t}
          ]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Benefit by External ID

  Get a benefit by external ID.

  **Scopes**: `benefits:read` `benefits:write`
  """
  @spec get_external(external_id :: String.t(), opts :: keyword) ::
          {:ok,
           Polarex.BenefitCustom.t()
           | Polarex.BenefitDiscord.t()
           | Polarex.BenefitDownloadables.t()
           | Polarex.BenefitFeatureFlag.t()
           | Polarex.BenefitGitHubRepository.t()
           | Polarex.BenefitLicenseKeys.t()
           | Polarex.BenefitMeterCredit.t()
           | Polarex.BenefitSlackSharedChannel.t()}
          | {:error, Polarex.Error.t()}
  def get_external(external_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [external_id: external_id],
      call: {Polarex.Benefits, :get_external},
      url: "/v1/benefits/external/#{external_id}",
      method: :get,
      response: [
        {200,
         {:union,
          [
            {Polarex.BenefitCustom, :t},
            {Polarex.BenefitDiscord, :t},
            {Polarex.BenefitDownloadables, :t},
            {Polarex.BenefitFeatureFlag, :t},
            {Polarex.BenefitGitHubRepository, :t},
            {Polarex.BenefitLicenseKeys, :t},
            {Polarex.BenefitMeterCredit, :t},
            {Polarex.BenefitSlackSharedChannel, :t}
          ]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.AmbiguousExternalBenefitID, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Benefit Grants

  List the individual grants for a benefit.

  It's especially useful to check if a user has been granted a benefit.

  **Scopes**: `benefits:read` `benefits:write`

  ## Options

    * `is_granted`: Filter by granted status. If `true`, only granted benefits will be returned. If `false`, only revoked benefits will be returned. 
    * `customer_id`: Filter by customer.
    * `member_id`: Filter by member.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec grants(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.ListResourceBenefitGrant.t()} | {:error, Polarex.Error.t()}
  def grants(id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:customer_id, :is_granted, :limit, :member_id, :page])

    client.request(%{
      args: [id: id],
      call: {Polarex.Benefits, :grants},
      url: "/v1/benefits/#{id}/grants",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceBenefitGrant, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Benefits

  List benefits.

  **Scopes**: `benefits:read` `benefits:write`

  ## Options

    * `organization_id`: Filter by organization ID.
    * `type`: Filter by benefit type.
    * `id`: Filter by benefit IDs.
    * `external_id`: Filter by benefit external ID.
    * `exclude_id`: Exclude benefits with these IDs.
    * `catalog_id`: Filter by catalog ID.
    * `catalog_status`: Filter by catalog status.
    * `query`: Filter by description.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.
    * `metadata`: Filter by metadata key-value pairs. It uses the `deepObject` style, e.g. `?metadata[key]=value`.

  """
  @spec list(opts :: keyword) ::
          {:ok, Polarex.ListResourceBenefit.t()} | {:error, Polarex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      Keyword.take(opts, [
        :catalog_id,
        :catalog_status,
        :exclude_id,
        :external_id,
        :id,
        :limit,
        :metadata,
        :organization_id,
        :page,
        :query,
        :sorting,
        :type
      ])

    client.request(%{
      args: [],
      call: {Polarex.Benefits, :list},
      url: "/v1/benefits/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceBenefit, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Benefit

  Update a benefit.

  **Scopes**: `benefits:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(
          id :: String.t(),
          body ::
            Polarex.BenefitCustomUpdate.t()
            | Polarex.BenefitDiscordUpdate.t()
            | Polarex.BenefitDownloadablesUpdate.t()
            | Polarex.BenefitFeatureFlagUpdate.t()
            | Polarex.BenefitGitHubRepositoryUpdate.t()
            | Polarex.BenefitLicenseKeysUpdate.t()
            | Polarex.BenefitMeterCreditUpdate.t()
            | Polarex.BenefitSlackSharedChannelUpdate.t(),
          opts :: keyword
        ) ::
          {:ok,
           Polarex.BenefitCustom.t()
           | Polarex.BenefitDiscord.t()
           | Polarex.BenefitDownloadables.t()
           | Polarex.BenefitFeatureFlag.t()
           | Polarex.BenefitGitHubRepository.t()
           | Polarex.BenefitLicenseKeys.t()
           | Polarex.BenefitMeterCredit.t()
           | Polarex.BenefitSlackSharedChannel.t()}
          | {:error, Polarex.Error.t()}
  def update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.Benefits, :update},
      url: "/v1/benefits/#{id}",
      body: body,
      method: :patch,
      request: [
        {"application/json",
         {:union,
          [
            {Polarex.BenefitCustomUpdate, :t},
            {Polarex.BenefitDiscordUpdate, :t},
            {Polarex.BenefitDownloadablesUpdate, :t},
            {Polarex.BenefitFeatureFlagUpdate, :t},
            {Polarex.BenefitGitHubRepositoryUpdate, :t},
            {Polarex.BenefitLicenseKeysUpdate, :t},
            {Polarex.BenefitMeterCreditUpdate, :t},
            {Polarex.BenefitSlackSharedChannelUpdate, :t}
          ]}}
      ],
      response: [
        {200,
         {:union,
          [
            {Polarex.BenefitCustom, :t},
            {Polarex.BenefitDiscord, :t},
            {Polarex.BenefitDownloadables, :t},
            {Polarex.BenefitFeatureFlag, :t},
            {Polarex.BenefitGitHubRepository, :t},
            {Polarex.BenefitLicenseKeys, :t},
            {Polarex.BenefitMeterCredit, :t},
            {Polarex.BenefitSlackSharedChannel, :t}
          ]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
