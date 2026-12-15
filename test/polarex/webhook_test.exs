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
  end

  describe "decode/1" do
    test "decodes the type, the timestamp and the data as sent" do
      assert Webhook.decode(@body) ==
               {:ok,
                %{
                  type: "subscription.created",
                  timestamp: ~U[2026-12-15 11:59:58Z],
                  data: %{"id" => "sub_1", "status" => "active", "amount" => 1000}
                }}
    end

    test "rejects a body that is not an event" do
      assert Webhook.decode("[]") == {:error, :invalid_payload}
      assert Webhook.decode("{") == {:error, :invalid_payload}
      assert Webhook.decode(~s({"type":"a.b","data":{}})) == {:error, :invalid_payload}

      assert Webhook.decode(~s({"type":"a.b","timestamp":"soon","data":{}})) ==
               {:error, :invalid_payload}
    end
  end

  test "event/4 verifies, then decodes" do
    assert {:ok, %{type: "subscription.created", data: %{"id" => "sub_1"}}} =
             Webhook.event(@body, signed(@body, @key), @secret, now: @now)

    assert Webhook.event(@body, signed(@body, "wrong"), @secret, now: @now) ==
             {:error, :invalid_signature}
  end

  defp signed(body, key, at \\ @now) do
    id = "msg_1"
    timestamp = at |> DateTime.to_unix() |> Integer.to_string()
    mac = :crypto.mac(:hmac, :sha256, key, "#{id}.#{timestamp}.#{body}")

    %{
      "webhook-id" => id,
      "webhook-timestamp" => timestamp,
      "webhook-signature" => "v1," <> Base.encode64(mac)
    }
  end
end
