defmodule Polarex do
  @moduledoc """
  Elixir client for the [Polar](https://polar.sh) API.

  Operations live in one module per resource, named after Polar's operation
  ids: `Polarex.Checkouts.create/2`, `Polarex.Subscriptions.list/1`,
  `Polarex.Customers.Members.create/3`. Each returns `{:ok, result}` or
  `{:error, %Polarex.Error{}}` and accepts these options after its own:

    * `:headers` - extra request headers
    * `:req_options` - `Req` options for this call, merged over
      `config :polarex, req_options: ...`

  See `Polarex.Support.Client` for how requests are encoded, retried and
  instrumented, `Polarex.Webhook` for webhooks and `stream/2` for paginated
  lists.
  """

  @doc """
  Streams the items of a paginated list operation across its pages.

  `list` is a list operation taking options, such as
  `&Polarex.Subscriptions.list/1`; `opts` are passed to every call, with
  `:page` set to each page in turn from `opts[:page]` or 1. Set `:limit` to
  choose the page size. Pages are fetched lazily, one when the previous one is
  used up, until the response's `pagination` says there is no next page.

      Polarex.stream(&Polarex.Subscriptions.list/1, external_customer_id: id, limit: 100)
      |> Enum.filter(&(&1.status == "active"))

  For an operation that takes path parameters, capture it:
  `Polarex.stream(&Polarex.Customers.Members.list(customer_id, &1))`.

  A failed page raises its `Polarex.Error` from the function consuming the
  stream. To get it as `{:error, %Polarex.Error{}}` instead, use `fetch_all/2`.
  """
  @spec stream((keyword -> {:ok, term} | {:error, Polarex.Error.t()}), keyword) :: Enumerable.t()
  def stream(list, opts \\ []) when is_function(list, 1) do
    Stream.resource(
      fn -> Keyword.get(opts, :page, 1) end,
      fn
        :done -> {:halt, :done}
        page -> fetch_page(list, opts, page)
      end,
      fn _page -> :ok end
    )
  end

  @doc """
  Fetches the items of every page of a list operation, as `stream/2` does.

  Returns `{:ok, items}`, or `{:error, %Polarex.Error{}}` when a page fails.

      {:ok, subscriptions} = Polarex.fetch_all(&Polarex.Subscriptions.list/1, limit: 100)
  """
  @spec fetch_all((keyword -> {:ok, term} | {:error, Polarex.Error.t()}), keyword) ::
          {:ok, list} | {:error, Polarex.Error.t()}
  def fetch_all(list, opts \\ []) do
    {:ok, list |> stream(opts) |> Enum.to_list()}
  rescue
    error in Polarex.Error -> {:error, error}
  end

  defp fetch_page(list, opts, page) do
    case list.(Keyword.put(opts, :page, page)) do
      {:ok, %{items: items, pagination: pagination}} when is_list(items) ->
        {items, next_page(pagination, page, items)}

      {:ok, other} ->
        raise ArgumentError, "expected a paginated list, got: #{inspect(other)}"

      {:error, %Polarex.Error{} = error} ->
        raise error
    end
  end

  defp next_page(_pagination, _page, []), do: :done

  defp next_page(%{max_page: max_page}, page, _items) when is_integer(max_page) and page < max_page, do: page + 1

  defp next_page(%{has_next_page: true}, page, _items), do: page + 1
  defp next_page(_pagination, _page, _items), do: :done
end
