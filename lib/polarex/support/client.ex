defmodule Polarex.Support.Client do
  @moduledoc """
  Runs the requests the generated operations describe, with `Req`, and decodes
  successful responses into their structs.

  Extra `Req` options can be set globally with `config :polarex, req_options:`
  and per call with the `req_options:` option; the per-call ones win.

  Requests are only retried when they are safe to repeat (GET); mutating
  requests are never retried automatically. Override through `req_options` if
  you know better.

  Every request carries a `polar-version` header pinned to
  `Polarex.APIVersion.version/0`, the API version the structs were generated
  from. A `polar-version` passed per call through `headers:` takes precedence.

  ## Encoding

  A request body drops the `nil` fields of structs, so unset fields are not
  sent, except fields whose only value is `null`, such as
  `Polarex.SubscriptionUpdateClear`'s `pending_update`. A plain map is sent as given, `nil` included: pass a map to send
  `null`, as in `%{discount_id: nil}`.

  Query parameters given a list repeat the key (`product_id=a&product_id=b`),
  a map is sent in the deepObject style (`metadata[plan]=pro`), dates are sent
  in ISO 8601 and `nil` values are left out.

  ## Telemetry

  Each call runs in a `:telemetry.span/3` under `[:polarex, :request]`:

    * `[:polarex, :request, :start]` - measurements `:system_time` and
      `:monotonic_time`; metadata `:operation` (`{module, function}`, such as
      `{Polarex.Checkouts, :create}`), `:method` and `:url` (the request path)
    * `[:polarex, :request, :stop]` - measurements `:duration` and
      `:monotonic_time`; the start metadata plus `:result` (`:ok` or `:error`),
      `:status` (the HTTP status, `nil` when no response came) and, on
      `:error`, `:error` (the `Polarex.Error`)
    * `[:polarex, :request, :exception]` - measurements `:duration` and
      `:monotonic_time`; the start metadata plus `:kind`, `:reason` and
      `:stacktrace`
  """
  alias Polarex.Support.Translator

  @calendar_structs [DateTime, Date, Time, NaiveDateTime]

  @doc "Runs the request described by a generated operation."
  @spec request(map) :: {:ok, term} | {:error, Polarex.Error.t()}
  def request(%{method: method, url: url, call: call} = descriptor) do
    metadata = %{operation: call, method: method, url: url}

    :telemetry.span([:polarex, :request], metadata, fn ->
      response = descriptor |> build_request() |> Req.request()
      result = handle_response(response, descriptor)
      {result, Map.merge(metadata, stop_metadata(response, result))}
    end)
  end

  defp stop_metadata({:ok, %Req.Response{status: status}}, {:ok, _value}), do: %{result: :ok, status: status}

  defp stop_metadata(_response, {:error, error}), do: %{result: :error, status: error.status, error: error}

  defp build_request(%{method: method, url: url} = descriptor) do
    [
      url: build_endpoint(url),
      method: method,
      body: encode_body(descriptor[:body]),
      params: descriptor |> Map.get(:query, []) |> encode_query(),
      auth: {:bearer, Application.fetch_env!(:polarex, :access_token)},
      headers: [{"content-type", "application/json"}] ++ Keyword.get(descriptor.opts, :headers, []),
      retry: retry_policy(method)
    ]
    |> Keyword.merge(Application.get_env(:polarex, :req_options, []))
    |> Keyword.merge(Keyword.get(descriptor.opts, :req_options, []))
    |> Req.new()
    # put_new so a polar-version given through headers/req_options wins.
    |> Req.Request.put_new_header("polar-version", Polarex.APIVersion.version())
  end

  # Only idempotent requests may be repeated without asking the caller.
  defp retry_policy(:get), do: :safe_transient
  defp retry_policy(_method), do: false

  defp handle_response({:ok, %Req.Response{status: status, body: body}}, _descriptor)
       when status < 300 and body in [nil, ""], do: {:ok, nil}

  defp handle_response({:ok, %Req.Response{status: status, body: body}}, descriptor) when status < 300,
    do: {:ok, Translator.translate(response_type(descriptor, status), body)}

  defp handle_response({:ok, %Req.Response{status: status, body: body} = response}, descriptor) do
    validation_errors =
      descriptor |> response_type(status) |> Translator.translate(body) |> validation_errors()

    {:error,
     %Polarex.Error{
       status: status,
       type: error_type(body),
       message: error_message(status, body, validation_errors),
       validation_errors: validation_errors,
       retry_after: retry_after(response),
       headers: response.headers,
       body: body
     }}
  end

  defp handle_response({:error, %{reason: reason}}, _descriptor) do
    {:error, %Polarex.Error{reason: reason, message: "transport error: #{inspect(reason)}"}}
  end

  defp handle_response({:error, exception}, _descriptor) do
    {:error, %Polarex.Error{reason: exception, message: "transport error: #{inspect(exception)}"}}
  end

  defp response_type(%{response: response}, status), do: response |> Map.new() |> Map.get(status)

  defp error_type(%{"error" => type}) when is_binary(type), do: type
  defp error_type(_body), do: nil

  defp error_message(_status, _body, [%Polarex.ValidationError{msg: msg} | _]) when is_binary(msg), do: msg

  defp error_message(_status, %{"detail" => detail}, _errors) when is_binary(detail), do: detail

  defp error_message(_status, %{"message" => message}, _errors) when is_binary(message), do: message

  defp error_message(status, _body, _errors), do: "HTTP response status: #{status}"

  defp validation_errors(%Polarex.HTTPValidationError{detail: detail}) when is_list(detail),
    do: Enum.filter(detail, &is_struct(&1, Polarex.ValidationError))

  defp validation_errors(_decoded), do: []

  defp retry_after(response) do
    with [value | _] <- Req.Response.get_header(response, "retry-after"),
         {seconds, ""} when seconds >= 0 <- Integer.parse(value) do
      seconds
    else
      _ -> nil
    end
  end

  defp build_endpoint(path) do
    :polarex
    |> Application.fetch_env!(:server)
    |> URI.parse()
    |> Map.put(:path, path)
    |> to_string()
  end

  defp encode_body(nil), do: nil
  defp encode_body(body), do: body |> to_json() |> JSON.encode!()

  defp to_json(%module{} = value) when module in @calendar_structs, do: value

  defp to_json(%module{} = struct) do
    null_fields = null_fields(module)

    struct
    |> Map.from_struct()
    |> Map.reject(fn {key, value} -> is_nil(value) and key not in null_fields end)
    |> to_json()
  end

  defp to_json(map) when is_map(map), do: Map.new(map, fn {key, value} -> {key, to_json(value)} end)

  defp to_json(list) when is_list(list), do: Enum.map(list, &to_json/1)
  defp to_json(value), do: value

  defp null_fields(module) do
    if function_exported?(module, :__fields__, 1) do
      for {field, :null} <- module.__fields__(:t), do: field
    else
      []
    end
  end

  defp encode_query(query), do: Enum.flat_map(query, fn {key, value} -> query_pairs(key, value) end)

  defp query_pairs(_key, nil), do: []
  defp query_pairs(key, list) when is_list(list), do: Enum.flat_map(list, &query_pairs(key, &1))

  defp query_pairs(key, %module{} = value) when module in @calendar_structs,
    do: [{to_string(key), module.to_iso8601(value)}]

  defp query_pairs(key, map) when is_map(map) and not is_struct(map),
    do: Enum.flat_map(map, fn {field, value} -> query_pairs("#{key}[#{field}]", value) end)

  defp query_pairs(key, value), do: [{to_string(key), to_string(value)}]
end
