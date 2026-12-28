defmodule Polarex.Products do
  @moduledoc """
  Provides API endpoints related to products
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Product

  Create a product.

  **Scopes**: `products:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create(
          body :: Polarex.ProductCreateOneTime.t() | Polarex.ProductCreateRecurring.t(),
          opts :: keyword
        ) :: {:ok, Polarex.Product.t()} | {:error, Polarex.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.Products, :create},
      url: "/v1/products/",
      body: body,
      method: :post,
      request: [
        {"application/json",
         {:union, [{Polarex.ProductCreateOneTime, :t}, {Polarex.ProductCreateRecurring, :t}]}}
      ],
      response: [
        {201, {Polarex.Product, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete Product

  Delete a product.

  Only products without orders, subscriptions, trials or discounts can be deleted.
  Products that are in use can only be archived.

  **Scopes**: `products:write`
  """
  @spec delete(id :: String.t(), opts :: keyword) :: {:ok, nil} | {:error, Polarex.Error.t()}
  def delete(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.Products, :delete},
      url: "/v1/products/#{id}",
      method: :delete,
      response: [
        {204, :null},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.ProductNotDeletable, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Product

  Get a product by ID.

  **Scopes**: `products:read` `products:write`
  """
  @spec get(id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.Product.t()} | {:error, Polarex.Error.t()}
  def get(id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id],
      call: {Polarex.Products, :get},
      url: "/v1/products/#{id}",
      method: :get,
      response: [
        {200, {Polarex.Product, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Product by External ID

  Get a product by external ID.

  **Scopes**: `products:read` `products:write`
  """
  @spec get_external(external_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.Product.t()} | {:error, Polarex.Error.t()}
  def get_external(external_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [external_id: external_id],
      call: {Polarex.Products, :get_external},
      url: "/v1/products/external/#{external_id}",
      method: :get,
      response: [
        {200, {Polarex.Product, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {409, {Polarex.AmbiguousExternalProductID, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Products

  List products.

  **Scopes**: `products:read` `products:write`

  ## Options

    * `id`: Filter by product ID.
    * `external_id`: Filter by product external ID.
    * `organization_id`: Filter by organization ID.
    * `catalog_id`: Filter by catalog ID.
    * `catalog_status`: Filter by catalog status.
    * `query`: Filter by product name.
    * `is_archived`: Filter on archived products.
    * `is_recurring`: Filter on recurring products. If `true`, only subscriptions tiers are returned. If `false`, only one-time purchase products are returned. 
    * `benefit_id`: Filter products granting specific benefit.
    * `visibility`: Filter by visibility.
    * `meter_id`: Filter products with a metered price on one of these meters.
    * `custom_field_slug`: Filter products with one of these custom fields attached.
    * `page`: Page number, defaults to 1.
    * `limit`: Size of a page, defaults to 10. Maximum is 100.
    * `sorting`: Sorting criterion. Several criteria can be used simultaneously and will be applied in order. Add a minus sign `-` before the criteria name to sort by descending order.
    * `metadata`: Filter by metadata key-value pairs. It uses the `deepObject` style, e.g. `?metadata[key]=value`.

  """
  @spec list(opts :: keyword) ::
          {:ok, Polarex.ListResourceProduct.t()} | {:error, Polarex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client

    query =
      Keyword.take(opts, [
        :benefit_id,
        :catalog_id,
        :catalog_status,
        :custom_field_slug,
        :external_id,
        :id,
        :is_archived,
        :is_recurring,
        :limit,
        :metadata,
        :meter_id,
        :organization_id,
        :page,
        :query,
        :sorting,
        :visibility
      ])

    client.request(%{
      args: [],
      call: {Polarex.Products, :list},
      url: "/v1/products/",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.ListResourceProduct, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Product

  Update a product.

  **Scopes**: `products:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(id :: String.t(), body :: Polarex.ProductUpdate.t(), opts :: keyword) ::
          {:ok, Polarex.Product.t()} | {:error, Polarex.Error.t()}
  def update(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.Products, :update},
      url: "/v1/products/#{id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Polarex.ProductUpdate, :t}}],
      response: [
        {200, {Polarex.Product, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Update Product Benefits

  Update benefits granted by a product.

  **Scopes**: `products:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update_benefits(
          id :: String.t(),
          body :: Polarex.ProductBenefitsUpdate.t(),
          opts :: keyword
        ) :: {:ok, Polarex.Product.t()} | {:error, Polarex.Error.t()}
  def update_benefits(id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [id: id, body: body],
      call: {Polarex.Products, :update_benefits},
      url: "/v1/products/#{id}/benefits",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.ProductBenefitsUpdate, :t}}],
      response: [
        {200, {Polarex.Product, :t}},
        {403, {Polarex.NotPermitted, :t}},
        {404, {Polarex.ResourceNotFound, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
