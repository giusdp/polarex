defmodule Polarex.Generator.Processor do
  @moduledoc """
  Processor for `oapi_generator` that names operations from their ids.

  Polar's operation ids are colon-separated paths such as
  `customers:members:create`: every segment but the last names a module and the
  last one the function (`Polarex.Customers.Members.create/3`). Tags are not
  used, so each operation is generated once. A function name that repeats its
  module's resource loses it: `customer_portal:members:list_members` becomes
  `Polarex.CustomerPortal.Members.list`.

  Schemas with declared properties and typed `additionalProperties`, such as
  event metadata, are free-form maps: they decode and encode as plain maps.
  """
  use OpenAPI.Processor

  alias OpenAPI.Processor.Naming
  alias OpenAPI.Processor.Schema, as: Processed
  alias OpenAPI.Spec.Path.Operation
  alias OpenAPI.Spec.Schema

  @impl OpenAPI.Processor
  def operation_module_names(_state, %Operation{} = operation) do
    {modules, _function} = split_id(operation)
    [modules |> Enum.map(&Naming.normalize_identifier(&1, :camel)) |> Module.concat()]
  end

  @impl OpenAPI.Processor
  def operation_function_name(_state, %Operation{} = operation) do
    {modules, function} = split_id(operation)

    function
    |> Naming.normalize_identifier()
    |> drop_resource(modules |> List.last() |> resource())
    |> String.to_atom()
  end

  @impl OpenAPI.Processor
  def ignore_schema?(_state, %Schema{properties: properties, additional_properties: extra})
      when map_size(properties) > 0 and (is_struct(extra, Schema) or is_tuple(extra)),
      do: true

  def ignore_schema?(state, schema), do: OpenAPI.Processor.ignore_schema?(state, schema)

  @impl OpenAPI.Processor
  def schema_format(_state, %Processed{output_format: :none, type_name: :map}), do: :none
  def schema_format(state, schema), do: OpenAPI.Processor.schema_format(state, schema)

  @impl OpenAPI.Processor
  def schema_module_and_type(_state, %Processed{output_format: :none, type_name: :map}),
    do: {nil, :map}

  def schema_module_and_type(state, schema),
    do: OpenAPI.Processor.schema_module_and_type(state, schema)

  @doc "Splits an operation id into its module segments and its function segment."
  @spec split_id(Operation.t()) :: {[String.t()], String.t()}
  def split_id(%Operation{operation_id: id}) do
    {modules, [function]} = id |> String.split(":") |> Enum.uniq() |> Enum.split(-1)
    {modules, function}
  end

  defp resource(module) do
    module
    |> Naming.normalize_identifier()
    |> String.split("_")
    |> List.last()
    |> String.trim_trailing("s")
  end

  defp drop_resource(function, resource) do
    case Regex.run(~r/^(.+)_#{resource}s?$/, function) do
      [_match, verb] -> verb
      nil -> function
    end
  end
end
