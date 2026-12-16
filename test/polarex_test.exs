defmodule PolarexTest do
  use ExUnit.Case, async: false

  setup do
    Application.put_env(:polarex, :req_options, plug: {Req.Test, Polarex})
    on_exit(fn -> Application.delete_env(:polarex, :req_options) end)
  end

  describe "stream/2" do
    test "yields the items of every page" do
      Req.Test.expect(Polarex, 3, &page(&1, 3))

      assert (&Polarex.Subscriptions.list/1)
             |> Polarex.stream(external_customer_id: "c", limit: 2)
             |> Enum.map(& &1.id) == ["1-a", "1-b", "2-a", "2-b", "3-a", "3-b"]
    end

    test "fetches a page only when the previous one is used up" do
      Req.Test.expect(Polarex, 1, &page(&1, 3))

      assert (&Polarex.Subscriptions.list/1) |> Polarex.stream() |> Enum.take(2) |> length() == 2
    end

    test "follows cursor pagination" do
      Req.Test.expect(Polarex, 2, fn conn ->
        page = page_number(conn)

        Req.Test.json(conn, %{
          "items" => [%{"id" => page}],
          "pagination" => %{"has_next_page" => page == "1"}
        })
      end)

      assert (&Polarex.Events.list/1) |> Polarex.stream() |> Enum.map(& &1.id) == ["1", "2"]
    end

    test "raises the error of a failed page" do
      Req.Test.expect(Polarex, 2, &failing_second_page/1)

      stream = Polarex.stream(&Polarex.Subscriptions.list/1)

      assert_raise Polarex.Error, "No", fn -> Enum.to_list(stream) end
    end
  end

  describe "fetch_all/2" do
    test "returns the items of every page" do
      Req.Test.expect(Polarex, 2, &page(&1, 2))

      assert {:ok, items} = Polarex.fetch_all(&Polarex.Subscriptions.list/1)
      assert Enum.map(items, & &1.id) == ["1-a", "1-b", "2-a", "2-b"]
    end

    test "returns the error of a failed second page" do
      Req.Test.expect(Polarex, 2, &failing_second_page/1)

      assert {:error, %Polarex.Error{status: 403, type: "NotPermitted"}} =
               Polarex.fetch_all(&Polarex.Subscriptions.list/1)
    end
  end

  defp failing_second_page(conn) do
    case page_number(conn) do
      "1" ->
        page(conn, 3)

      "2" ->
        conn
        |> Plug.Conn.put_status(403)
        |> Req.Test.json(%{"error" => "NotPermitted", "detail" => "No"})
    end
  end

  defp page(conn, max_page) do
    page = page_number(conn)

    Req.Test.json(conn, %{
      "items" => [%{"id" => "#{page}-a"}, %{"id" => "#{page}-b"}],
      "pagination" => %{"total_count" => max_page * 2, "max_page" => max_page}
    })
  end

  defp page_number(conn), do: URI.decode_query(conn.query_string)["page"]
end
