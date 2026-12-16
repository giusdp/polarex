defmodule Polarex.Webhook do
  @moduledoc """
  Verifies and decodes the webhooks Polar sends.

  Polar signs webhooks with the [Standard Webhooks](https://www.standardwebhooks.com)
  scheme: the `webhook-signature` header holds one or more space-separated
  `v1,<base64>` signatures, each an HMAC-SHA256 of `"<webhook-id>.<webhook-timestamp>.<body>"`.

  Pass the endpoint's secret as the dashboard shows it (`whsec_...`). Polar has
  used two keys for it: endpoints created on or after 8 September 2026 use the
  base64 key after the `whsec_` prefix, older ones the UTF-8 bytes of the whole
  secret. A signature made with either is accepted.

  Verify against the raw request body, byte for byte, before any JSON parsing.
  With Plug, keep it through a `:body_reader` on `Plug.Parsers`, or read it
  with `Plug.Conn.read_body/2` in the webhook's route.

      with {:ok, %{type: "subscription.created", data: subscription}} <-
             Polarex.Webhook.event(raw_body, conn.req_headers, secret) do
        handle(subscription)
      end

  `data` is the event's struct, such as `%Polarex.Subscription{}`, decoded as
  the operations decode their responses (`Polarex.Webhook.Types` lists the
  structs). For an event type without a generated schema, or a body that does
  not fit its schema, it is the JSON object as Polar sent it, with string keys.

  Each delivery's `webhook-id` is the event's id: it stays the same across
  retries, so use it to drop duplicates.
  """
  alias Polarex.Support.Translator
  alias Polarex.Webhook.Types

  @tolerance 300

  @typedoc "Request headers, as a map or a list of pairs such as `conn.req_headers`."
  @type headers ::
          %{optional(String.t()) => String.t() | [String.t()]} | [{String.t(), String.t()}]

  @typedoc """
  A decoded event: its `type`, such as `"subscription.updated"`, its
  `timestamp` and its `data`, the event's struct, or the JSON object as Polar
  sent it (string keys) when the type has no struct or the body does not fit it.
  """
  @type event :: %{type: String.t(), timestamp: DateTime.t(), data: struct | map}

  @type verify_error :: :missing_headers | :invalid_timestamp | :stale | :invalid_signature

  @doc """
  Checks that `raw_body` was signed by Polar with `secret` within the tolerance.

  Raises `ArgumentError` when `secret` is not a string, such as an unset `nil`.

  The reasons for `{:error, reason}` tell a missing or malformed header, a
  timestamp outside the tolerance (in the past or the future) and a signature
  that matches no key apart; Polar's SDKs answer all of them with a 403.

  ## Options

    * `:now` - the current time, a `DateTime` (defaults to `DateTime.utc_now/0`)
    * `:tolerance` - how far, in seconds, the `webhook-timestamp` may be from
      `:now` (defaults to #{@tolerance})
  """
  @spec verify(binary, headers, String.t(), keyword) :: :ok | {:error, verify_error}
  def verify(raw_body, headers, secret, opts \\ [])

  def verify(_raw_body, _headers, secret, _opts) when not is_binary(secret), do: invalid_secret!(secret)

  def verify(raw_body, headers, secret, opts) do
    headers = normalize_headers(headers)

    with {:ok, id, timestamp, signatures} <- fetch_headers(headers),
         {:ok, sent_at} <- parse_timestamp(timestamp),
         :ok <- check_age(sent_at, opts) do
      check_signatures(signatures, secret, "#{id}.#{timestamp}.#{raw_body}")
    end
  end

  @doc """
  Decodes a webhook body without verifying it.

  Returns `{:error, :invalid_payload}` unless the body is a JSON object with a
  string `type`, an ISO 8601 `timestamp` and an object `data`. Never raises:
  `data` that does not decode into its struct stays a map.
  """
  @spec decode(binary) :: {:ok, event} | {:error, :invalid_payload}
  def decode(raw_body) do
    with {:ok, %{"type" => type, "timestamp" => sent_at, "data" => data}}
         when is_binary(type) and is_binary(sent_at) and is_map(data) <- JSON.decode(raw_body),
         {:ok, timestamp, _offset} <- DateTime.from_iso8601(sent_at) do
      {:ok, %{type: type, timestamp: timestamp, data: decode_data(type, data)}}
    else
      _invalid -> {:error, :invalid_payload}
    end
  end

  @doc "Verifies a webhook with `verify/4`, then decodes it with `decode/1`."
  @spec event(binary, headers, String.t(), keyword) ::
          {:ok, event} | {:error, verify_error | :invalid_payload}
  def event(raw_body, headers, secret, opts \\ []) do
    with :ok <- verify(raw_body, headers, secret, opts), do: decode(raw_body)
  end

  @doc """
  Signs `raw_body` with `secret` as Polar does, returning the headers
  `verify/4` checks. Meant for tests.

  ## Options

    * `:id` - the `webhook-id` (defaults to a random `msg_...` id)
    * `:now` - the signing time, a `DateTime` (defaults to `DateTime.utc_now/0`)
  """
  @spec sign(binary, String.t(), keyword) :: %{String.t() => String.t()}
  def sign(raw_body, secret, opts \\ [])

  def sign(_raw_body, secret, _opts) when not is_binary(secret), do: invalid_secret!(secret)

  def sign(raw_body, secret, opts) do
    id = Keyword.get_lazy(opts, :id, fn -> "msg_" <> Base.url_encode64(:crypto.strong_rand_bytes(16), padding: false) end)
    timestamp = opts |> Keyword.get_lazy(:now, &DateTime.utc_now/0) |> DateTime.to_unix() |> Integer.to_string()
    mac = :crypto.mac(:hmac, :sha256, hd(keys(secret)), "#{id}.#{timestamp}.#{raw_body}")

    %{"webhook-id" => id, "webhook-timestamp" => timestamp, "webhook-signature" => "v1," <> Base.encode64(mac)}
  end

  defp invalid_secret!(secret) do
    raise ArgumentError, "expected the webhook secret to be a string, got: #{inspect(secret)}"
  end

  defp decode_data(type, data) do
    case Types.data_type(type) do
      nil -> data
      data_type -> translate(data_type, data)
    end
  end

  defp translate(data_type, data) do
    case Translator.translate(data_type, data) do
      %_{} = decoded -> decoded
      _unfit -> data
    end
  end

  defp normalize_headers(headers) do
    Map.new(headers, fn
      {name, [value | _]} -> {String.downcase(name), value}
      {name, value} -> {String.downcase(name), value}
    end)
  end

  defp fetch_headers(%{"webhook-id" => id, "webhook-timestamp" => timestamp, "webhook-signature" => signatures}),
    do: {:ok, id, timestamp, signatures}

  defp fetch_headers(_headers), do: {:error, :missing_headers}

  defp parse_timestamp(timestamp) do
    case Integer.parse(timestamp) do
      {seconds, ""} -> {:ok, seconds}
      _invalid -> {:error, :invalid_timestamp}
    end
  end

  defp check_age(sent_at, opts) do
    now = opts |> Keyword.get_lazy(:now, &DateTime.utc_now/0) |> DateTime.to_unix()

    if abs(now - sent_at) <= Keyword.get(opts, :tolerance, @tolerance) do
      :ok
    else
      {:error, :stale}
    end
  end

  defp check_signatures(signatures, secret, content) do
    macs = for key <- keys(secret), do: :crypto.mac(:hmac, :sha256, key, content)

    if Enum.any?(String.split(signatures), &signed?(&1, macs)) do
      :ok
    else
      {:error, :invalid_signature}
    end
  end

  defp signed?("v1," <> signature, macs) do
    case Base.decode64(signature) do
      {:ok, sent} ->
        Enum.any?(macs, &(byte_size(&1) == byte_size(sent) and :crypto.hash_equals(&1, sent)))

      :error ->
        false
    end
  end

  defp signed?(_other_version, _macs), do: false

  defp keys("whsec_" <> encoded = secret) do
    case Base.decode64(encoded, padding: false) do
      {:ok, key} -> [key, secret]
      :error -> [secret]
    end
  end

  defp keys(secret), do: [secret]
end
