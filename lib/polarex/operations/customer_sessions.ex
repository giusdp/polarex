defmodule Polarex.CustomerSessions do
  @moduledoc """
  Provides API endpoint related to customer sessions
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Customer Session

  Create a customer session.

  Pass `member_id` or `external_member_id` to create a member session for a
  specific member of a team customer. If you omit both, Polar creates a member
  session for the customer's owner.

  **Scopes**: `customer_sessions:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create(
          body ::
            Polarex.CustomerSessionCustomerExternalIDCreate.t()
            | Polarex.CustomerSessionCustomerIDCreate.t(),
          opts :: keyword
        ) :: {:ok, Polarex.CustomerSession.t()} | {:error, Polarex.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerSessions, :create},
      url: "/v1/customer-sessions/",
      body: body,
      method: :post,
      request: [
        {"application/json",
         {:union,
          [
            {Polarex.CustomerSessionCustomerExternalIDCreate, :t},
            {Polarex.CustomerSessionCustomerIDCreate, :t}
          ]}}
      ],
      response: [
        {201, {Polarex.CustomerSession, :t}},
        {403, {Polarex.HostedPortalUnavailable, :t}},
        {409, {Polarex.AmbiguousExternalCustomerID, :t}},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
