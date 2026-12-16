# Polarex: Polar.sh Elixir Client

[![Hex.pm](https://img.shields.io/hexpm/v/polarex)](https://hex.pm/packages/polarex)
[![Documentation](https://img.shields.io/badge/hex-docs-blue)](https://hexdocs.pm/polarex)

---

> [!IMPORTANT]
> From 1.0.0 Polarex speaks Polar API version `2027-01`. Versions 0.9.0 to 0.13.x speak `2026-10`.
> Upgrading to 1.0.0 moves you to the `2027-01` API: see [API versioning](#api-versioning).

| Polarex     | Polar API version |
| ----------- | ----------------- |
| 1.x         | `2027-01`         |
| 0.9 to 0.13 | `2026-10`         |

Polarex is a typed Elixir client for the [Polar](https://polar.sh) API, generated from Polar's OpenAPI spec. Full reference: [hexdocs.pm/polarex](https://hexdocs.pm/polarex).

## Install

```elixir
def deps do
  [
    {:polarex, "~> 1.3.0"}
  ]
end
```

## Quick start

```elixir
# config/runtime.exs
config :polarex,
  server: "https://sandbox-api.polar.sh", # or "https://api.polar.sh"
  access_token: System.fetch_env!("POLAR_ACCESS_TOKEN")
```

```elixir
case Polarex.Checkouts.create(%Polarex.CheckoutProductsCreate{products: [product_id]}) do
  {:ok, %Polarex.Checkout{url: url}} -> {:ok, url}
  {:error, %Polarex.Error{} = error} -> {:error, error}
end
```

Each resource is a module and each operation a function named after Polar's operation id: `Polarex.Subscriptions.list/1`, `Polarex.Customers.get_external/2`, `Polarex.Customers.Members.create/3`, `Polarex.CustomerPortal.Orders.list/1`. Every operation takes a keyword list of options last: its query parameters, `headers:` and `req_options:` (any [`Req` option](https://hexdocs.pm/req/Req.html#new/1), merged over `config :polarex, req_options: [...]`).

## Errors

A failure is `{:error, %Polarex.Error{}}`. Match on `status` and on `type`, Polar's error name:

```elixir
case Polarex.Subscriptions.revoke(id) do
  {:ok, subscription} -> subscription
  {:error, %Polarex.Error{status: 404}} -> :gone
  {:error, %Polarex.Error{status: 403, type: "AlreadyCanceledSubscription"}} -> :already_canceled
  {:error, %Polarex.Error{status: 429, retry_after: seconds}} -> {:retry_in, seconds}
  {:error, %Polarex.Error{status: 422, validation_errors: errors}} -> {:invalid, errors}
  {:error, %Polarex.Error{status: nil, reason: reason}} -> {:unreachable, reason}
end
```

## Sending null

Unset (`nil`) fields of a struct are not sent, except those that only take `null`, as in `%Polarex.SubscriptionUpdateClear{}`. To send `null`, for example to remove a subscription's discount, pass a map: it is sent as given.

```elixir
Polarex.Subscriptions.update(id, %{discount_id: nil})
```

## Pagination

`Polarex.stream/2` turns a list operation into a lazy stream of its items across pages. A failed page raises its `Polarex.Error`; `Polarex.fetch_all/2` returns all items as `{:ok, items}` or the failure as `{:error, %Polarex.Error{}}`.

```elixir
Polarex.stream(&Polarex.Subscriptions.list/1, external_customer_id: user_id, limit: 100)
|> Enum.filter(&(&1.status == "active"))
```

## Webhooks

`Polarex.Webhook.event/4` checks the signature and the timestamp of a delivery against the endpoint's `whsec_...` secret, then decodes the payload by its type. It needs the raw request body, byte for byte. In Phoenix, `Plug.Parsers` consumes the body before the controller runs, so keep a copy with a body reader:

```elixir
defmodule MyAppWeb.CacheBodyReader do
  def read_body(conn, opts) do
    with {:ok, body, conn} <- Plug.Conn.read_body(conn, opts) do
      {:ok, body, Plug.Conn.assign(conn, :raw_body, body)}
    end
  end
end

# endpoint.ex
plug Plug.Parsers,
  parsers: [:urlencoded, :multipart, :json],
  json_decoder: JSON,
  body_reader: {MyAppWeb.CacheBodyReader, :read_body, []}
```

Then, in the webhook's controller:

```elixir
case Polarex.Webhook.event(conn.assigns.raw_body, conn.req_headers, secret) do
  {:ok, %{type: "subscription.active", data: %Polarex.Subscription{customer: %{external_id: customer_id}}}} -> activate(customer_id)
  {:ok, _other_event} -> :ignore
  {:error, _reason} -> :reject # answer 403
end
```

The event has `type`, `timestamp` (a `DateTime`, for ordering deliveries) and `data`, the event's struct: `%Polarex.Subscription{}` for `subscription.*`, `%Polarex.Order{}` for `order.*`, and so on, with nested structs and dates decoded as in API responses. For an event type without a schema in the library (`Polarex.Webhook.Types` lists those with one), `data` is the JSON object as Polar sent it, a map with string keys.

To test a webhook handler, sign a body as Polar would; the headers are the ones `event/4` checks:

```elixir
headers = Polarex.Webhook.sign(body, secret)
{:ok, event} = Polarex.Webhook.event(body, headers, secret)
```

## Retries

GET requests are retried on transient failures; requests that change something are never retried by default, since repeating them can create a second checkout or order. Opt in per call through `req_options`, for example `req_options: [retry: :transient, max_retries: 3]`.

- Ingesting events with `external_id` set is safe to retry: Polar skips an event whose `external_id` it already has and counts it in the response's `duplicates`.
- A create that timed out may or may not have happened: look the resource up (by its external id or metadata) before creating it again.

## Testing

Stub Polar with [`Req.Test`](https://hexdocs.pm/req/Req.Test.html) and turn retries off so failures return at once:

```elixir
# config/test.exs
config :polarex, req_options: [plug: {Req.Test, Polarex}, retry: false]
```

```elixir
test "reports a rejected checkout" do
  Req.Test.expect(Polarex, fn conn ->
    conn
    |> Plug.Conn.put_status(422)
    |> Req.Test.json(%{"detail" => [%{"loc" => ["body", "products"], "msg" => "Field required", "type" => "missing"}]})
  end)

  assert {:error, %Polarex.Error{status: 422, message: "Field required"}} =
           Polarex.Checkouts.create(%Polarex.CheckoutProductsCreate{})
end

test "backs off when rate limited" do
  Req.Test.expect(Polarex, fn conn ->
    conn
    |> Plug.Conn.put_resp_header("retry-after", "2")
    |> Plug.Conn.put_status(429)
    |> Req.Test.json(%{"error" => "TooManyRequests", "detail" => "Rate limit exceeded"})
  end)

  assert {:error, %Polarex.Error{status: 429, retry_after: 2}} = Polarex.Products.list([])
end
```

Stubs belong to the test process. When the call runs in another process, such as a `Task` or a GenServer, allow it with `Req.Test.allow(Polarex, self(), pid)`.

## Telemetry

Every call emits `[:polarex, :request, :start | :stop | :exception]`. The metadata has the `:operation` (`{module, function}`), `:method` and `:url`; `:stop` adds `:result`, the HTTP `:status` and, on failure, the `:error`. See `Polarex.Support.Client` for the full list.

## API versioning

Polar versions its API by date (`YYYY-MM`, a new one every quarter) and picks the version from the `Polar-Version` request header; requests without it follow whatever Polar currently calls Current, which changes under you every quarter.

Each Polarex release is generated from one API version and pins every request to it, so responses always match the bundled structs:

```elixir
Polarex.APIVersion.version()
#=> "2027-01"
```

Upgrading Polarex is how you move to a newer API version. Each Polar API version is a major version of Polarex, so a `~> 1.0` requirement never moves you to a new API contract. Polar adjusts dated versions while they are current, and the weekly sync brings those changes in as minor and patch releases.

A `polar-version` header passed to a call takes precedence, e.g. `headers: [{"polar-version", "2026-04"}]`, but the structs will still describe the pinned version.

## Upgrading from 1.0.0 to 1.1.0

1.1.0 renames the operations after Polar's operation ids:

- The resource prefix is gone from function names: `Polarex.Checkouts.checkouts_create` is `Polarex.Checkouts.create/2`, `Polarex.Subscriptions.subscriptions_list` is `Polarex.Subscriptions.list/1`.
- Nested resources are nested modules: `Polarex.Members.customers_members_create` is `Polarex.Customers.Members.create/3`, `Polarex.Clients.oauth2_clients_oauth2_create_client` is `Polarex.Oauth2.Clients.create/2`.
- The customer portal lives under `Polarex.CustomerPortal`: `Polarex.CustomerPortal.customer_portal_orders_list` is `Polarex.CustomerPortal.Orders.list/1`, `Polarex.CustomerSession.customer_portal_customer_session_introspect` is `Polarex.CustomerPortal.CustomerSession.introspect/1`. The `Polarex.CustomerSession` struct is unchanged.
- A function that repeated its resource drops it: `list_members` is `list`, `assign_seat` is `assign`, `create_client` is `create`.
- `Polarex.Public`, `Polarex.CLI` and `Polarex.MCP`, which repeated every operation, are removed. Operations that were only in a tag module, such as `Polarex.Customers.customer_portal_customers_get`, are now only in their own module (`Polarex.CustomerPortal.Customers.get/1`).
- Event metadata (`Polarex.EventMetadataInput`, `Polarex.EventMetadataOutput` and their `Polarex.CostMetadata*` and `Polarex.LLMMetadata` parts) is a plain map with Polar's keys, such as `"_cost"` and `"_llm"`.

## Contributing

Most of the library is generated; don't edit `lib/polarex/operations`, `lib/polarex/schemas` or `lib/polarex/api_version.ex` by hand.

- The `Sync OpenAPI Spec` workflow runs weekly: it follows Polar's Current API version, or the newer one `openapi.json` is already on, regenerates `lib/`, deletes modules Polar removed and opens a PR that auto-merges when CI passes. Running it manually with a `version` input regenerates from that version, but a later weekly run moves a version older than Polar's Current forward again.
- Locally, `mix sdk.build [VERSION | --current]` fetches the spec and regenerates; `mix sdk.gen` regenerates from the committed `openapi.json`.
- How operations are named and what is generated lives in `dev/generator`; the HTTP client, decoding and errors in `lib/polarex/support` and `lib/polarex/error.ex`. Fixes there are welcome as pull requests.
