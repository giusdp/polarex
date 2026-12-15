defmodule Polarex.Customers.Members do
  @moduledoc """
  Provides API endpoints related to customers/members
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Member

  Create a new member for a customer.

  Only B2B customers with the member management feature enabled can add members.
  The authenticated user or organization must have access to the customer's organization.

  **Scopes**: `members:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create(id :: String.t(), body :: Polarex.MemberCreateFromCustomer.t(), opts :: keyword) ::
          {:ok, Polarex.Member.t()} | {:error, Polarex.Error.t()}
  def create(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.Customers.Members, :create},
      url: "/v1/customers/#{id}/members",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.MemberCreateFromCustomer, :t}}],
      response: [
        {201, {Polarex.Member, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Create Member by Customer External ID

  Create a new member for a customer identified by its external ID.

  **Scopes**: `members:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create_external(
          external_id :: String.t(),
          body :: Polarex.MemberCreateFromCustomer.t(),
          opts :: keyword
        ) :: {:ok, Polarex.Member.t()} | {:error, Polarex.Error.t()}
  def create_external(external_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [external_id: external_id, body: body],
      call: {Polarex.Customers.Members, :create_external},
      url: "/v1/customers/external/#{external_id}/members",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.MemberCreateFromCustomer, :t}}],
      response: [
        {201, {Polarex.Member, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.AmbiguousExternalCustomerID, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Member

  Delete a member of a customer.

  **Scopes**: `members:write`
  """
  @spec delete(id :: String.t(), member_id :: String.t(), opts :: keyword) ::
          {:ok, nil} | {:error, Polarex.Error.t()}
  def delete(id, member_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, member_id: member_id],
      call: {Polarex.Customers.Members, :delete},
      url: "/v1/customers/#{id}/members/#{member_id}",
      method: :delete,
      response: [
        {204, :null},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Member by External ID

  Delete a member by external ID for a customer identified by its external ID.

  **Scopes**: `members:write`
  """
  @spec delete_external(
          external_id :: String.t(),
          member_external_id :: String.t(),
          opts :: keyword
        ) :: {:ok, nil} | {:error, Polarex.Error.t()}
  def delete_external(external_id, member_external_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [external_id: external_id, member_external_id: member_external_id],
      call: {Polarex.Customers.Members, :delete_external},
      url: "/v1/customers/external/#{external_id}/members/#{member_external_id}",
      method: :delete,
      response: [
        {204, :null},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.AmbiguousExternalCustomerID, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Member

  Get a member of a customer by its ID.

  **Scopes**: `members:read` `members:write`
  """
  @spec get(id :: String.t(), member_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.Member.t()} | {:error, Polarex.Error.t()}
  def get(id, member_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, member_id: member_id],
      call: {Polarex.Customers.Members, :get},
      url: "/v1/customers/#{id}/members/#{member_id}",
      method: :get,
      response: [
        {200, {Polarex.Member, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Member by External ID

  Get a member by external ID for a customer identified by its external ID.

  **Scopes**: `members:read` `members:write`
  """
  @spec get_external(external_id :: String.t(), member_external_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.Member.t()} | {:error, Polarex.Error.t()}
  def get_external(external_id, member_external_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [external_id: external_id, member_external_id: member_external_id],
      call: {Polarex.Customers.Members, :get_external},
      url: "/v1/customers/external/#{external_id}/members/#{member_external_id}",
      method: :get,
      response: [
        {200, {Polarex.Member, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.AmbiguousExternalCustomerID, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Members

  List the members of a customer.

  **Scopes**: `members:read` `members:write`

  ## Options

    * `role`: Filter by member role.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec list(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.ListResourceMember.t()} | {:error, Polarex.Error.t()}
  def list(id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :page, :role, :sorting])

    client.request(%{
      args: [id: id],
      call: {Polarex.Customers.Members, :list},
      url: "/v1/customers/#{id}/members",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceMember, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Members by Customer External ID

  List the members of a customer identified by its external ID.

  **Scopes**: `members:read` `members:write`

  ## Options

    * `role`: Filter by member role.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.

  """
  @spec list_external(external_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.ListResourceMember.t()} | {:error, Polarex.Error.t()}
  def list_external(external_id, opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:limit, :page, :role, :sorting])

    client.request(%{
      args: [external_id: external_id],
      call: {Polarex.Customers.Members, :list_external},
      url: "/v1/customers/external/#{external_id}/members",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceMember, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.AmbiguousExternalCustomerID, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Member

  Update a member of a customer.

  Only name, email and role can be updated.

  **Scopes**: `members:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(
          id :: String.t(),
          member_id :: String.t(),
          body :: Polarex.MemberUpdate.t(),
          opts :: keyword
        ) :: {:ok, Polarex.Member.t()} | {:error, Polarex.Error.t()}
  def update(id, member_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, member_id: member_id, body: body],
      call: {Polarex.Customers.Members, :update},
      url: "/v1/customers/#{id}/members/#{member_id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.MemberUpdate, :t}}],
      response: [
        {200, {Polarex.Member, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Member by External ID

  Update a member by external ID for a customer identified by its external ID.

  **Scopes**: `members:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update_external(
          external_id :: String.t(),
          member_external_id :: String.t(),
          body :: Polarex.MemberUpdate.t(),
          opts :: keyword
        ) :: {:ok, Polarex.Member.t()} | {:error, Polarex.Error.t()}
  def update_external(external_id, member_external_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [external_id: external_id, member_external_id: member_external_id, body: body],
      call: {Polarex.Customers.Members, :update_external},
      url: "/v1/customers/external/#{external_id}/members/#{member_external_id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.MemberUpdate, :t}}],
      response: [
        {200, {Polarex.Member, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.AmbiguousExternalCustomerID, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
