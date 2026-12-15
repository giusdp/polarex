defmodule Polarex.SchemasTest do
  use ExUnit.Case, async: true

  alias Polarex.Support.Translator

  {:ok, modules} = :application.get_key(:polarex, :modules)

  @schemas Enum.filter(
             modules,
             &(Code.ensure_loaded?(&1) and function_exported?(&1, :__fields__, 1))
           )

  test "the generated schemas exist" do
    assert length(@schemas) > 400
  end

  test "every schema decodes a body that fits it" do
    for schema <- @schemas, body = sample({schema, :t}, 3), body != %{} do
      assert %^schema{} = Translator.translate({schema, :t}, body),
             "#{inspect(schema)} did not decode"
    end
  end

  test "every schema decodes a body that does not fit it without raising" do
    for schema <- @schemas,
        junk <- ["junk", 42, 1.5, true, [], [%{"a" => 1}], %{"a" => [1]}] do
      body =
        Map.new(schema.__fields__(:t), fn {field, _type} -> {Atom.to_string(field), junk} end)

      assert %^schema{} = Translator.translate({schema, :t}, Map.put(body, "x", 1))
      Translator.translate({schema, :t}, junk)
    end
  end

  defp sample(_type, 0), do: %{}
  defp sample(:string, _depth), do: "text"
  defp sample({:string, "date-time"}, _depth), do: "2026-01-02T03:04:05Z"
  defp sample({:string, "date"}, _depth), do: "2026-01-02"
  defp sample({:string, _format}, _depth), do: "text"
  defp sample(:integer, _depth), do: 1
  defp sample(:number, _depth), do: 1.5
  defp sample(:boolean, _depth), do: true
  defp sample(:map, _depth), do: %{"key" => "value"}
  defp sample(:null, _depth), do: nil
  defp sample(:unknown, _depth), do: %{"key" => "value"}
  defp sample({:const, value}, _depth), do: value
  defp sample({:enum, [value | _]}, _depth), do: value

  defp sample({:union, types}, depth),
    do: types |> Enum.reject(&(&1 == :null)) |> hd() |> sample(depth)

  defp sample([type], depth), do: [sample(type, depth)]

  defp sample({module, :t}, depth) do
    Map.new(module.__fields__(:t), fn {field, type} ->
      {Atom.to_string(field), sample(type, depth - 1)}
    end)
  end
end
