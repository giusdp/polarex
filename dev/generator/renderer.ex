defmodule Polarex.Generator.Renderer do
  @moduledoc """
  Renderer for `oapi_generator` whose specs match what `Polarex.Support.Client`
  returns: an operation without a response body succeeds with `{:ok, nil}`.
  """
  use OpenAPI.Renderer

  @impl OpenAPI.Renderer
  def render_operation_spec(state, operation) do
    state
    |> OpenAPI.Renderer.render_operation_spec(operation)
    |> Macro.prewalk(fn
      {:|, meta, [:ok, error]} -> {:|, meta, [{:ok, nil}, error]}
      node -> node
    end)
  end
end
