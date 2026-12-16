defmodule Polarex.WebhookTest do
  use ExUnit.Case, async: true

  alias Polarex.Webhook

  @now ~U[2026-12-15 12:00:00Z]
  @key :crypto.strong_rand_bytes(24)
  @secret "whsec_" <> Base.encode64(@key)
  @body JSON.encode!(%{
          "type" => "subscription.created",
          "timestamp" => "2026-12-15T11:59:58Z",
          "api_version" => "2027-01",
          "event_id" => "evt_1",
          "data" => %{"id" => "sub_1", "status" => "active", "amount" => 1000}
        })

  describe "verify/4" do
    test "accepts a body signed with the base64 key of a whsec_ secret" do
      assert Webhook.verify(@body, signed(@body, @key), @secret, now: @now) == :ok
    end

    test "accepts a body signed with the whole secret, as older endpoints are" do
      assert Webhook.verify(@body, signed(@body, @secret), @secret, now: @now) == :ok
      assert Webhook.verify(@body, signed(@body, "plain"), "plain", now: @now) == :ok
    end

    test "accepts list headers such as conn.req_headers" do
      headers = @body |> signed(@key) |> Enum.to_list()
      assert Webhook.verify(@body, headers, @secret, now: @now) == :ok
    end

    test "rejects another secret or a changed body" do
      other = "whsec_" <> Base.encode64(:crypto.strong_rand_bytes(24))

      assert Webhook.verify(@body, signed(@body, @key), other, now: @now) ==
               {:error, :invalid_signature}

      assert Webhook.verify(@body <> " ", signed(@body, @key), @secret, now: @now) ==
               {:error, :invalid_signature}
    end

    test "rejects a timestamp outside the tolerance" do
      headers = signed(@body, @key, DateTime.shift(@now, second: -301))
      assert Webhook.verify(@body, headers, @secret, now: @now) == {:error, :stale}
      assert Webhook.verify(@body, headers, @secret, now: @now, tolerance: 400) == :ok
    end

    test "accepts any of several space-separated signatures" do
      headers =
        Map.update!(signed(@body, @key), "webhook-signature", &("v1,bm9wZQ== v2,x " <> &1))

      assert Webhook.verify(@body, headers, @secret, now: @now) == :ok
    end

    test "rejects missing headers and a malformed timestamp" do
      assert Webhook.verify(@body, %{}, @secret, now: @now) == {:error, :missing_headers}

      headers = Map.put(signed(@body, @key), "webhook-timestamp", "soon")
      assert Webhook.verify(@body, headers, @secret, now: @now) == {:error, :invalid_timestamp}
    end

    test "raises on a nil secret" do
      message = "expected the webhook secret to be a string, got: nil"
      assert_raise ArgumentError, message, fn -> Webhook.verify(@body, signed(@body, @key), nil) end
      assert_raise ArgumentError, message, fn -> Webhook.event(@body, signed(@body, @key), nil) end
    end
  end

  describe "decode/1" do
    test "decodes the data of a subscription event into its struct" do
      body =
        event("subscription.updated", %{
          "id" => "sub_1",
          "status" => "active",
          "amount" => 1000,
          "current_period_end" => "2027-01-15T12:00:00Z",
          "customer" => %{"id" => "cus_1", "external_id" => "user_1", "created_at" => "2026-01-01T00:00:00Z"},
          "product" => %{"id" => "prod_1", "name" => "Pro", "created_at" => "2026-02-01T00:00:00Z"},
          "meters" => [%{"id" => "sm_1", "consumed_units" => 3.0}]
        })

      assert {:ok, %{type: "subscription.updated", timestamp: ~U[2026-12-15 11:59:58Z], data: subscription}} =
               Webhook.decode(body)

      assert %Polarex.Subscription{
               id: "sub_1",
               status: "active",
               amount: 1000,
               current_period_end: ~U[2027-01-15 12:00:00Z],
               customer: %Polarex.SubscriptionCustomer{external_id: "user_1", created_at: ~U[2026-01-01 00:00:00Z]},
               product: %Polarex.Product{name: "Pro", created_at: ~U[2026-02-01 00:00:00Z]},
               meters: [%Polarex.SubscriptionMeter{id: "sm_1", consumed_units: 3.0}]
             } = subscription
    end

    test "decodes order and customer events into their structs" do
      order = event("order.paid", %{"id" => "ord_1", "status" => "paid", "customer" => %{"id" => "cus_1"}})

      assert {:ok, %{data: %Polarex.Order{id: "ord_1", customer: %Polarex.OrderCustomer{id: "cus_1"}}}} =
               Webhook.decode(order)

      customer = event("customer.created", %{"id" => "cus_1", "type" => "team", "name" => "Acme"})
      assert {:ok, %{data: %Polarex.CustomerTeam{id: "cus_1", name: "Acme"}}} = Webhook.decode(customer)
    end

    test "keeps the data of an unknown event type as sent" do
      assert {:ok, %{type: "thing.happened", data: %{"id" => "x_1"}}} =
               Webhook.decode(event("thing.happened", %{"id" => "x_1"}))
    end

    test "keeps data that fits none of its structs as sent" do
      data = %{"id" => "cus_1", "type" => "robot"}
      assert {:ok, %{type: "customer.updated", data: ^data}} = Webhook.decode(event("customer.updated", data))
    end

    test "rejects a body that is not an event" do
      assert Webhook.decode("[]") == {:error, :invalid_payload}
      assert Webhook.decode("{") == {:error, :invalid_payload}
      assert Webhook.decode(~s({"type":"a.b","data":{}})) == {:error, :invalid_payload}

      assert Webhook.decode(~s({"type":"a.b","timestamp":"soon","data":{}})) ==
               {:error, :invalid_payload}
    end
  end

  describe "sign/3" do
    test "signs headers that verify/4 accepts" do
      assert Webhook.verify(@body, Webhook.sign(@body, @secret), @secret) == :ok
      assert Webhook.verify(@body, Webhook.sign(@body, "plain"), "plain") == :ok
    end

    test "takes the id and time" do
      assert %{"webhook-id" => "msg_x", "webhook-timestamp" => "1797336000"} =
               headers = Webhook.sign(@body, @secret, id: "msg_x", now: @now)

      assert headers == signed(@body, @key, @now, "msg_x")
    end
  end

  test "event/4 verifies, then decodes" do
    assert {:ok, %{type: "subscription.created", data: %Polarex.Subscription{id: "sub_1"}}} =
             Webhook.event(@body, signed(@body, @key), @secret, now: @now)

    assert Webhook.event(@body, signed(@body, "wrong"), @secret, now: @now) ==
             {:error, :invalid_signature}
  end

  test "every event type's data names generated schemas" do
    for {_event, type} <- Polarex.Webhook.Types.all(), {module, :t} <- modules(type) do
      assert Code.ensure_loaded?(module)
      assert function_exported?(module, :__fields__, 1)
    end
  end

  defp modules({:union, types}), do: types
  defp modules(type), do: [type]

  defp event(type, data) do
    JSON.encode!(%{"type" => type, "timestamp" => "2026-12-15T11:59:58Z", "data" => data})
  end

  defp signed(body, key, at \\ @now, id \\ "msg_1") do
    timestamp = at |> DateTime.to_unix() |> Integer.to_string()
    mac = :crypto.mac(:hmac, :sha256, key, "#{id}.#{timestamp}.#{body}")

    %{
      "webhook-id" => id,
      "webhook-timestamp" => timestamp,
      "webhook-signature" => "v1," <> Base.encode64(mac)
    }
  end
end
