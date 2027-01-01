defmodule Polarex.Customers do
  @moduledoc """
  Provides API endpoints related to customers
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Customer

  Create a customer.

  Set `external_id` to the customer's ID in your system to look it up by that ID.

  **Scopes**: `customers:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create(
          body :: Polarex.CustomerIndividualCreate.t() | Polarex.CustomerTeamCreate.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.CustomerIndividual.t() | Polarex.CustomerTeam.t()}
          | {:error, Polarex.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.Customers, :create},
      url: "/v1/customers/",
      body: body,
      method: :post,
      request: [
        {"application/json",
         {:union, [{Polarex.CustomerIndividualCreate, :t}, {Polarex.CustomerTeamCreate, :t}]}}
      ],
      response: [
        {201, {:union, [{Polarex.CustomerIndividual, :t}, {Polarex.CustomerTeam, :t}]}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Customer

  Delete a customer.

  This action cannot be undone and will immediately:
  - Cancel any active subscriptions for the customer
  - Revoke all their benefits
  - Clear any `external_id`

  Use it only in the context of deleting a user within your
  own service. Otherwise, use more granular API endpoints to cancel
  a specific subscription or revoke certain benefits.

  Note: The customers information will nonetheless be retained for historic
  orders and subscriptions.

  Set `anonymize=true` to also anonymize PII for GDPR compliance.

  **Scopes**: `customers:write`

  ## Options

    * `anonymize`: If true, also anonymize the customer's personal data for GDPR compliance. This replaces email with a hashed version, hashes name and billing name (name preserved for businesses with tax_id), clears billing address, and removes OAuth account data. The customer's member records are anonymized too.

  """
  @spec delete(id :: String.t(), opts :: keyword) :: {:ok, nil} | {:error, Polarex.Error.t()}
  def delete(id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:anonymize])

    client.request(%{
      args: [id: id],
      call: {Polarex.Customers, :delete},
      url: "/v1/customers/#{id}",
      method: :delete,
      query: query,
      response: [
        {204, :null},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Customer by External ID

  Delete a customer by external ID.

  Immediately cancels any active subscriptions and revokes any active benefits.

  Set `anonymize=true` to also anonymize PII for GDPR compliance.

  **Scopes**: `customers:write`

  ## Options

    * `anonymize`: If true, also anonymize the customer's personal data for GDPR compliance. The customer's member records are anonymized too.

  """
  @spec delete_external(external_id :: String.t(), opts :: keyword) ::
          {:ok, nil} | {:error, Polarex.Error.t()}
  def delete_external(external_id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:anonymize])

    client.request(%{
      args: [external_id: external_id],
      call: {Polarex.Customers, :delete_external},
      url: "/v1/customers/external/#{external_id}",
      method: :delete,
      query: query,
      response: [
        {204, :null},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Customer

  Get a customer by ID.

  **Scopes**: `customers:read` `customers:write`
  """
  @spec get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerIndividual.t() | Polarex.CustomerTeam.t()}
          | {:error, Polarex.Error.t()}
  def get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.Customers, :get},
      url: "/v1/customers/#{id}",
      method: :get,
      response: [
        {200, {:union, [{Polarex.CustomerIndividual, :t}, {Polarex.CustomerTeam, :t}]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Customer by External ID

  Get a customer by external ID.

  **Scopes**: `customers:read` `customers:write`
  """
  @spec get_external(external_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerIndividual.t() | Polarex.CustomerTeam.t()}
          | {:error, Polarex.Error.t()}
  def get_external(external_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [external_id: external_id],
      call: {Polarex.Customers, :get_external},
      url: "/v1/customers/external/#{external_id}",
      method: :get,
      response: [
        {200, {:union, [{Polarex.CustomerIndividual, :t}, {Polarex.CustomerTeam, :t}]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Customer State

  Get a customer state by ID.

  The customer state includes information about
  the customer's active subscriptions and benefits.

  It's the ideal endpoint to use when you need to get a full overview
  of a customer's status.

  **Scopes**: `customers:read` `customers:write`
  """
  @spec get_state(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerStateIndividual.t() | Polarex.CustomerStateTeam.t()}
          | {:error, Polarex.Error.t()}
  def get_state(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.Customers, :get_state},
      url: "/v1/customers/#{id}/state",
      method: :get,
      response: [
        {200, {:union, [{Polarex.CustomerStateIndividual, :t}, {Polarex.CustomerStateTeam, :t}]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Customer State by External ID

  Get a customer state by external ID.

  The customer state includes information about
  the customer's active subscriptions and benefits.

  It's the ideal endpoint to use when you need to get a full overview
  of a customer's status.

  **Scopes**: `customers:read` `customers:write`
  """
  @spec get_state_external(external_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerStateIndividual.t() | Polarex.CustomerStateTeam.t()}
          | {:error, Polarex.Error.t()}
  def get_state_external(external_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [external_id: external_id],
      call: {Polarex.Customers, :get_state_external},
      url: "/v1/customers/external/#{external_id}/state",
      method: :get,
      response: [
        {200, {:union, [{Polarex.CustomerStateIndividual, :t}, {Polarex.CustomerStateTeam, :t}]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Customers

  List customers.

  **Scopes**: `customers:read` `customers:write`

  ## Options

    * `organization_id`: Filter by organization ID.
    * `email`: Filter by exact email.
    * `query`: Filter by name, email, or external ID.
    * `active`: Filter by active customers, i.e. customers with at least one trialing, active or past_due subscription.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.
    * `metadata`: Filter by metadata key-value pairs. It uses the `deepObject` style, e.g. `?metadata[key]=value`.

  """
  @spec list(opts :: keyword) ::
          {:ok, Polarex.ListResourceCustomer.t()} | {:error, Polarex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      Keyword.take(opts, [
        :active,
        :email,
        :limit,
        :metadata,
        :organization_id,
        :page,
        :query,
        :sorting
      ])

    client.request(%{
      args: [],
      call: {Polarex.Customers, :list},
      url: "/v1/customers/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceCustomer, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Customer Payment Methods

  Get saved payment methods of a customer.

  **Scopes**: `customers:read` `customers:write`

  ## Options

    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec list_payment_methods(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.ListResourcePaymentMethod.t()} | {:error, Polarex.Error.t()}
  def list_payment_methods(id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :page])

    client.request(%{
      args: [id: id],
      call: {Polarex.Customers, :list_payment_methods},
      url: "/v1/customers/#{id}/payment-methods",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourcePaymentMethod, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Customer Payment Methods by External ID

  Get saved payment methods of a customer by external ID.

  **Scopes**: `customers:read` `customers:write`

  ## Options

    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.

  """
  @spec list_payment_methods_external(external_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.ListResourcePaymentMethod.t()} | {:error, Polarex.Error.t()}
  def list_payment_methods_external(external_id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :page])

    client.request(%{
      args: [external_id: external_id],
      call: {Polarex.Customers, :list_payment_methods_external},
      url: "/v1/customers/external/#{external_id}/payment-methods",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourcePaymentMethod, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Customer

  Update a customer.

  **Scopes**: `customers:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(id :: String.t(), body :: Polarex.CustomerUpdate.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerIndividual.t() | Polarex.CustomerTeam.t()}
          | {:error, Polarex.Error.t()}
  def update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.Customers, :update},
      url: "/v1/customers/#{id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.CustomerUpdate, :t}}],
      response: [
        {200, {:union, [{Polarex.CustomerIndividual, :t}, {Polarex.CustomerTeam, :t}]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Customer by External ID

  Update a customer by external ID.

  **Scopes**: `customers:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update_external(
          external_id :: String.t(),
          body :: Polarex.CustomerUpdateExternalID.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.CustomerIndividual.t() | Polarex.CustomerTeam.t()}
          | {:error, Polarex.Error.t()}
  def update_external(external_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [external_id: external_id, body: body],
      call: {Polarex.Customers, :update_external},
      url: "/v1/customers/external/#{external_id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.CustomerUpdateExternalID, :t}}],
      response: [
        {200, {:union, [{Polarex.CustomerIndividual, :t}, {Polarex.CustomerTeam, :t}]}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
