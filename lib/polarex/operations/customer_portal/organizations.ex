defmodule Polarex.CustomerPortal.Organizations do
  @moduledoc """
  Provides API endpoint related to customer portal/organizations
  """

  @default_client Polarex.Support.Client

  @doc """
  Get Organization

  Get a customer portal's organization by slug.
  """
  @spec get(slug :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerOrganizationData.t()} | {:error, Polarex.Error.t()}
  def get(slug, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [slug: slug],
      call: {Polarex.CustomerPortal.Organizations, :get},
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
end
