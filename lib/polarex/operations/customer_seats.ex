defmodule Polarex.CustomerSeats do
  @moduledoc """
  Provides API endpoints related to customer seats
  """

  @default_client Polarex.Support.Client

  @doc """
  Assign Seat

  Assign a seat for a subscription or order.

  **Scopes**: `customer_seats:write`

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec assign(body :: Polarex.SeatAssign.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerSeat.t()} | {:error, Polarex.Error.t()}
  def assign(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerSeats, :assign},
      url: "/v1/customer-seats",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.SeatAssign, :t}}],
      response: [
        {200, {Polarex.CustomerSeat, :t}},
        {400, :null},
        {401, :null},
        {403, :null},
        {404, :null},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Claim Seat

  Claim a customer seat with an invitation token.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec claim(body :: Polarex.SeatClaim.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerSeatClaimResponse.t()} | {:error, Polarex.Error.t()}
  def claim(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Polarex.CustomerSeats, :claim},
      url: "/v1/customer-seats/claim",
      body: body,
      method: :post,
      request: [{"application/json", {Polarex.SeatClaim, :t}}],
      response: [
        {200, {Polarex.CustomerSeatClaimResponse, :t}},
        {400, :null},
        {403, :null},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Get Claim Info

  Get claim information for a customer seat invitation.
  """
  @spec get_claim_info(invitation_token :: String.t(), opts :: keyword) ::
          {:ok, Polarex.SeatClaimInfo.t()} | {:error, Polarex.Error.t()}
  def get_claim_info(invitation_token, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [invitation_token: invitation_token],
      call: {Polarex.CustomerSeats, :get_claim_info},
      url: "/v1/customer-seats/claim/#{invitation_token}",
      method: :get,
      response: [
        {200, {Polarex.SeatClaimInfo, :t}},
        {400, :null},
        {403, :null},
        {404, :null},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  List Seats

  List seats for a subscription or order.

  **Scopes**: `customer_seats:read`

  ## Options

    * `subscription_id`
    * `order_id`

  """
  @spec list(opts :: keyword) :: {:ok, Polarex.SeatsList.t()} | {:error, Polarex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:order_id, :subscription_id])

    client.request(%{
      args: [],
      call: {Polarex.CustomerSeats, :list},
      url: "/v1/customer-seats",
      method: :get,
      query: query,
      response: [
        {200, {Polarex.SeatsList, :t}},
        {401, :null},
        {403, :null},
        {404, :null},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Resend Invitation

  Resend an invitation for a pending customer seat.

  **Scopes**: `customer_seats:write`
  """
  @spec resend_invitation(seat_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerSeat.t()} | {:error, Polarex.Error.t()}
  def resend_invitation(seat_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [seat_id: seat_id],
      call: {Polarex.CustomerSeats, :resend_invitation},
      url: "/v1/customer-seats/#{seat_id}/resend",
      method: :post,
      response: [
        {200, {Polarex.CustomerSeat, :t}},
        {400, :null},
        {401, :null},
        {403, :null},
        {404, :null},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Revoke Seat

  Revoke a customer seat.

  **Scopes**: `customer_seats:write`
  """
  @spec revoke(seat_id :: String.t(), opts :: keyword) ::
          {:ok, Polarex.CustomerSeat.t()} | {:error, Polarex.Error.t()}
  def revoke(seat_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [seat_id: seat_id],
      call: {Polarex.CustomerSeats, :revoke},
      url: "/v1/customer-seats/#{seat_id}",
      method: :delete,
      response: [
        {200, {Polarex.CustomerSeat, :t}},
        {401, :null},
        {403, :null},
        {404, :null},
        {422, {Polarex.HTTPValidationError, :t}}
      ],
      opts: opts
    })
  end
end
