defmodule Polarex.CustomerSessions do
  @moduledoc """
  Provides API endpoint related to customer sessions
  """

  @default_client Polarex.Support.Client

  @doc """
  Create Customer Session

  Create a customer session.

  For organizations with `member_model_enabled`, this will automatically
  create a member session for the owner member of the customer.

  **Scopes**: `customer_sessions:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec customer_sessions_create(
          body ::
            Polarex.CustomerSessionCustomerExternalIDCreate.t()
            | Polarex.CustomerSessionCustomerIDCreate.t(),
          opts :: keyword
        ) ::
          {:ok, Polarex.CustomerSession.t()}
          | {:error,
             Polarex.AmbiguousExternalCustomerID.t()
             | Polarex.HTTPValidationError.t()
             | Polarex.HostedPortalUnavailable.t()}
  def customer_sessions_create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerSessions, :customer_sessions_create},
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
