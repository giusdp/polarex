defmodule Polarex.Support.Translator do
  @moduledoc """
  Decodes response bodies into the generated structs.

  Decoding never raises: a value that does not fit its declared type, such as
  an unparseable date or a non-map body where a struct is expected, is returned
  as Polar sent it. A union decodes to the member whose `const` and `enum`
  fields agree with the body; when none does, the body is returned as it is.
  """

  @typedoc "A type as the generator writes it in `__fields__/1` and operation descriptors."
  @type type :: term

  @doc "Decodes `body` as `type`."
  @spec translate(type, term) :: term
  def translate(_type, nil), do: nil

  def translate({:string, format}, body)
      when format in [:date_time, "date-time"] and is_binary(body),
      do: parse_datetime(body)

  def translate({:string, "date"}, body) when is_binary(body), do: parse_date(body)
  def translate(:integer, body) when is_binary(body), do: parse_integer(body)
  def translate([type], body) when is_list(body), do: Enum.map(body, &translate(type, &1))

  def translate({:union, types}, body) do
    case best_match(types, body) do
      nil -> body
      type -> translate(type, body)
    end
  end

  def translate({module, :t}, body) when is_atom(module) and body == %{}, do: %{}

  def translate({module, :t}, body) when is_atom(module) and is_map(body) do
    fields =
      Map.new(module.__fields__(:t), fn {field, type} ->
        {field, translate(type, Map.get(body, Atom.to_string(field)))}
      end)

    struct(module, fields)
  end

  def translate(_type, body), do: body

  defp best_match(types, body) do
    types
    |> Enum.map(&{&1, fit(&1, body)})
    |> Enum.reject(&match?({_type, nil}, &1))
    |> Enum.max_by(fn {_type, score} -> score end, fn -> {nil, nil} end)
    |> elem(0)
  end

  # nil when `body` cannot be a `type`, otherwise a score that grows with the
  # fields of the body the type knows, so the closest member of a union wins.
  defp fit(:null, body), do: fits(is_nil(body))
  defp fit(:map, body), do: fits(is_map(body))
  defp fit(:string, body), do: fits(is_binary(body))
  defp fit({:string, _format}, body), do: fits(is_binary(body))
  defp fit(:boolean, body), do: fits(is_boolean(body))
  defp fit(:integer, body), do: fits(is_integer(body))
  defp fit(:number, body), do: fits(is_number(body))
  defp fit(:unknown, _body), do: 0
  defp fit({:const, value}, body), do: fits(body == value)
  defp fit({:enum, values}, body), do: fits(body in values)
  defp fit([type], body) when is_list(body), do: fits(Enum.all?(body, &fit(type, &1)))

  defp fit({:union, types}, body) do
    types |> Enum.map(&fit(&1, body)) |> Enum.reject(&is_nil/1) |> Enum.max(fn -> nil end)
  end

  defp fit({module, :t}, body) when is_atom(module) and is_map(body) do
    Enum.reduce_while(module.__fields__(:t), 0, fn {field, type}, score ->
      case Map.fetch(body, Atom.to_string(field)) do
        {:ok, value} -> field_fit(type, value, score)
        :error -> {:cont, score}
      end
    end)
  end

  defp fit(_type, _body), do: nil

  defp field_fit({tag, _values} = type, value, score) when tag in [:const, :enum] do
    case fit(type, value) do
      nil -> {:halt, nil}
      _fits -> {:cont, score + 1}
    end
  end

  defp field_fit({module, :t} = type, value, score) when is_atom(module) and is_map(value),
    do: {:cont, score + 1 + (fit(type, value) || 0)}

  defp field_fit(_type, _value, score), do: {:cont, score + 1}

  defp fits(true), do: 0
  defp fits(false), do: nil

  defp parse_datetime(body) do
    case DateTime.from_iso8601(body) do
      {:ok, datetime, _offset} -> datetime
      {:error, _reason} -> parse_naive_datetime(body)
    end
  end

  defp parse_naive_datetime(body) do
    case NaiveDateTime.from_iso8601(body) do
      {:ok, datetime} -> datetime
      {:error, _reason} -> body
    end
  end

  defp parse_date(body) do
    case Date.from_iso8601(body) do
      {:ok, date} -> date
      {:error, _reason} -> body
    end
  end

  defp parse_integer(body) do
    case Integer.parse(body) do
      {integer, ""} -> integer
      _other -> body
    end
  end
end
