defmodule Polarex.Error do
  @moduledoc """
  A failed Polar API call.

  Every operation returns `{:error, %Polarex.Error{}}` on failure:

    * `status` - the HTTP status, or `nil` when the request got no response
    * `type` - Polar's error name from the body's `error` field, such as
      `"ResourceNotFound"` or `"CheckoutLocked"`, or `nil` when the body has none
    * `message` - a human-readable description: Polar's `detail`, or on a 422
      the first validation message
    * `validation_errors` - the decoded `Polarex.ValidationError` structs of a 422
    * `retry_after` - the seconds the `retry-after` header asks to wait, or `nil`
    * `headers` - the response headers, as `Req` gives them
    * `body` - the decoded response body
    * `reason` - the transport error when the request got no response

  Match on `status` and `type` rather than on `message`:

      case Polarex.Checkouts.create(params) do
        {:ok, checkout} -> checkout
        {:error, %Polarex.Error{status: 409, type: "CheckoutLocked"}} -> :locked
        {:error, %Polarex.Error{status: 429, retry_after: seconds}} -> {:retry_in, seconds}
        {:error, %Polarex.Error{status: nil, reason: reason}} -> {:unreachable, reason}
      end

  It is an exception, so it can also be raised.
  """

  defexception [
    :status,
    :type,
    :message,
    :reason,
    :body,
    :retry_after,
    headers: %{},
    validation_errors: []
  ]

  @type t :: %__MODULE__{
          status: integer | nil,
          type: String.t() | nil,
          message: String.t(),
          reason: term,
          body: term,
          retry_after: non_neg_integer | nil,
          headers: %{optional(String.t()) => [String.t()]},
          validation_errors: [Polarex.ValidationError.t()]
        }
end
