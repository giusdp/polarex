defmodule Polarex.Support.ClientTest do
  use ExUnit.Case, async: false

  @empty_page %{"items" => [], "pagination" => %{"total_count" => 0, "max_page" => 0}}

  setup do
    Application.put_env(:polarex, :req_options, plug: {Req.Test, Polarex})
    on_exit(fn -> Application.delete_env(:polarex, :req_options) end)
  end

  test "executes operations through req_options and returns typed structs" do
    Req.Test.expect(Polarex, fn conn ->
      assert conn.method == "GET"
      assert conn.request_path == "/v1/products/"

      Req.Test.json(conn, %{"items" => [], "pagination" => %{"total_count" => 0, "max_page" => 0}})
    end)

    assert {:ok,
            %Polarex.ListResourceProduct{
              items: [],
              pagination: %Polarex.Pagination{total_count: 0}
            }} =
             Polarex.Products.list([])
  end

  test "per-call req_options win over the application environment" do
    Application.put_env(:polarex, :req_options, plug: {Req.Test, UnusedPlug})

    Req.Test.expect(Polarex, fn conn ->
      Req.Test.json(conn, %{"items" => [], "pagination" => %{"total_count" => 0, "max_page" => 0}})
    end)

    assert {:ok, _list} = Polarex.Products.list(req_options: [plug: {Req.Test, Polarex}])
  end

  test "does not retry mutating requests and returns a typed error" do
    Req.Test.expect(Polarex, fn conn ->
      conn |> Plug.Conn.put_status(500) |> Req.Test.json(%{})
    end)

    assert {:error, %Polarex.Error{status: 500, message: "HTTP response status: 500"}} =
             Polarex.Customers.create(%Polarex.CustomerTeamCreate{type: "team"})
  end

  test "decodes validation errors on 422" do
    Req.Test.expect(Polarex, fn conn ->
      conn
      |> Plug.Conn.put_status(422)
      |> Req.Test.json(%{
        "detail" => [
          %{
            "loc" => ["body", "email"],
            "msg" => "value is not a valid email",
            "type" => "value_error"
          }
        ]
      })
    end)

    assert {:error, %Polarex.Error{status: 422, validation_errors: [error]}} =
             Polarex.Customers.create(%Polarex.CustomerTeamCreate{type: "team"})

    assert %Polarex.ValidationError{loc: ["body", "email"], msg: "value is not a valid email"} =
             error
  end

  test "treats empty success bodies as ok" do
    Req.Test.expect(Polarex, fn conn ->
      Plug.Conn.send_resp(conn, 204, "")
    end)

    assert {:ok, nil} = Polarex.Customers.delete("cus-1")
  end

  test "encodes nested structs in request bodies" do
    Req.Test.expect(Polarex, fn conn ->
      {:ok, body, conn} = Plug.Conn.read_body(conn)

      assert JSON.decode!(body) == %{
               "type" => "team",
               "owner" => %{"email" => "owner@example.com"}
             }

      Req.Test.json(conn, %{"message" => "irrelevant"})
    end)

    Polarex.Customers.create(%Polarex.CustomerTeamCreate{
      type: "team",
      owner: %Polarex.MemberOwnerCreate{email: "owner@example.com"}
    })
  end

  test "wraps transport errors" do
    Req.Test.expect(Polarex, &Req.Test.transport_error(&1, :econnrefused))

    assert {:error, %Polarex.Error{status: nil, reason: :econnrefused}} =
             Polarex.Products.list(req_options: [retry: false])
  end

  test "emits telemetry with the operation and status" do
    ref = :telemetry_test.attach_event_handlers(self(), [[:polarex, :request, :stop]])

    Req.Test.expect(Polarex, &Req.Test.json(&1, @empty_page))
    Polarex.Products.list([])

    assert_received {[:polarex, :request, :stop], ^ref, %{duration: _},
                     %{
                       operation: {Polarex.Products, :list},
                       method: :get,
                       url: "/v1/products/",
                       result: :ok,
                       status: 200
                     }}
  end

  test "emits telemetry with the error of a failed call" do
    ref = :telemetry_test.attach_event_handlers(self(), [[:polarex, :request, :stop]])

    Req.Test.expect(Polarex, fn conn ->
      conn |> Plug.Conn.put_status(404) |> Req.Test.json(%{"error" => "ResourceNotFound"})
    end)

    Polarex.Subscriptions.revoke("sub")

    assert_received {[:polarex, :request, :stop], ^ref, _measurements,
                     %{
                       operation: {Polarex.Subscriptions, :revoke},
                       result: :error,
                       status: 404,
                       error: %Polarex.Error{type: "ResourceNotFound"}
                     }}
  end

  test "pins the Polar-Version header to the generated API version" do
    Req.Test.expect(Polarex, fn conn ->
      assert [version] = Plug.Conn.get_req_header(conn, "polar-version")
      assert version == Polarex.APIVersion.version()
      assert version =~ ~r/^\d{4}-\d{2}$/

      Req.Test.json(conn, %{"items" => [], "pagination" => %{"total_count" => 0, "max_page" => 0}})
    end)

    assert {:ok, _list} = Polarex.Products.list([])
  end

  test "a per-call Polar-Version header wins over the pinned one" do
    Req.Test.expect(Polarex, fn conn ->
      assert Plug.Conn.get_req_header(conn, "polar-version") == ["2000-01"]

      Req.Test.json(conn, %{"items" => [], "pagination" => %{"total_count" => 0, "max_page" => 0}})
    end)

    assert {:ok, _list} = Polarex.Products.list(headers: [{"Polar-Version", "2000-01"}])
  end

  describe "request bodies" do
    test "omit a struct's nil fields" do
      Req.Test.expect(Polarex, fn conn ->
        assert read_json(conn) == %{"type" => "team"}
        Req.Test.json(conn, %{})
      end)

      Polarex.Customers.create(%Polarex.CustomerTeamCreate{type: "team"})
    end

    test "send a struct's fields whose only value is null" do
      Req.Test.expect(Polarex, fn conn ->
        assert read_json(conn) == %{"pending_update" => nil}
        Req.Test.json(conn, %{})
      end)

      Polarex.Subscriptions.update("sub", %Polarex.SubscriptionUpdateClear{})
    end

    test "send a plain map as given, nil as null" do
      Req.Test.expect(Polarex, fn conn ->
        assert read_json(conn) == %{"pending_update" => nil}
        Req.Test.json(conn, %{})
      end)

      Polarex.Subscriptions.update("sub", %{pending_update: nil})
    end

    test "send nils inside a map nested in a struct" do
      Req.Test.expect(Polarex, fn conn ->
        assert read_json(conn) == %{"type" => "team", "metadata" => %{"plan" => nil}}
        Req.Test.json(conn, %{})
      end)

      Polarex.Customers.create(%Polarex.CustomerTeamCreate{
        type: "team",
        metadata: %{"plan" => nil}
      })
    end
  end

  describe "query parameters" do
    test "repeat a list's values under one key" do
      Req.Test.expect(Polarex, fn conn ->
        assert conn.query_string |> URI.query_decoder() |> Enum.to_list() == [
                 {"product_id", "a"},
                 {"product_id", "b"}
               ]

        Req.Test.json(conn, @empty_page)
      end)

      assert {:ok, _page} = Polarex.Subscriptions.list(product_id: ["a", "b"])
    end

    test "encode a map in the deepObject style" do
      Req.Test.expect(Polarex, fn conn ->
        assert conn.query_string |> URI.query_decoder() |> Enum.sort() == [
                 {"metadata[plan]", "pro"},
                 {"metadata[seats]", "1"},
                 {"metadata[seats]", "2"}
               ]

        Req.Test.json(conn, @empty_page)
      end)

      assert {:ok, _page} =
               Polarex.Subscriptions.list(metadata: %{"plan" => "pro", "seats" => [1, 2]})
    end

    test "send dates as ISO 8601 and leave out nils" do
      Req.Test.expect(Polarex, fn conn ->
        assert URI.decode_query(conn.query_string) == %{
                 "started_after" => "2026-01-02T03:04:05Z",
                 "active" => "true"
               }

        Req.Test.json(conn, @empty_page)
      end)

      assert {:ok, _page} =
               Polarex.Subscriptions.list(
                 started_after: ~U[2026-01-02 03:04:05Z],
                 active: true,
                 customer_id: nil
               )
    end
  end

  describe "errors" do
    test "carry Polar's error type, the headers and the retry-after seconds" do
      Req.Test.expect(Polarex, fn conn ->
        conn
        |> Plug.Conn.put_resp_header("retry-after", "7")
        |> Plug.Conn.put_status(429)
        |> Req.Test.json(%{"error" => "TooManyRequests", "detail" => "Slow down"})
      end)

      assert {:error,
              %Polarex.Error{
                status: 429,
                type: "TooManyRequests",
                message: "Slow down",
                retry_after: 7,
                headers: %{"retry-after" => ["7"]}
              }} = Polarex.Events.ingest(%Polarex.EventsIngest{events: []})
    end

    test "tell conflicts apart by type" do
      Req.Test.expect(Polarex, fn conn ->
        conn
        |> Plug.Conn.put_status(409)
        |> Req.Test.json(%{"error" => "CheckoutLocked", "detail" => "Locked"})
      end)

      assert {:error, %Polarex.Error{status: 409, type: "CheckoutLocked", retry_after: nil}} =
               Polarex.Checkouts.create(%Polarex.CheckoutProductsCreate{
                 products: ["p"]
               })
    end

    test "use a 422's first validation message" do
      Req.Test.expect(Polarex, fn conn ->
        conn
        |> Plug.Conn.put_status(422)
        |> Req.Test.json(%{
          "detail" => [
            %{"loc" => ["body", "email"], "msg" => "value is not a valid email", "type" => "x"},
            %{"loc" => ["body", "name"], "msg" => "field required", "type" => "y"}
          ]
        })
      end)

      assert {:error, %Polarex.Error{status: 422, message: "value is not a valid email"}} =
               Polarex.Customers.create(%Polarex.CustomerTeamCreate{type: "team"})
    end
  end

  test "a success body that does not fit its type is returned as sent" do
    Req.Test.expect(Polarex, fn conn ->
      conn |> Plug.Conn.put_status(201) |> Req.Test.json(["unexpected"])
    end)

    assert {:ok, ["unexpected"]} =
             Polarex.Checkouts.create(%Polarex.CheckoutProductsCreate{products: ["p"]})
  end

  defp read_json(conn) do
    {:ok, body, _conn} = Plug.Conn.read_body(conn)
    JSON.decode!(body)
  end
end
