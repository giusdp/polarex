import Config

if Mix.env() == :dev do
  config :oapi_generator,
    default: [
      processor: Polarex.Generator.Processor,
      renderer: Polarex.Generator.Renderer,
      output: [
        field_casing: :snake,
        base_module: Polarex,
        default_client: Polarex.Support.Client,
        location: "lib/polarex",
        operation_subdirectory: "/operations/",
        schema_subdirectory: "/schemas/",
        types: [error: {Polarex.Error, :t}]
      ]
    ]
end

if Mix.env() in [:dev, :test] do
  config :polarex, server: "https://sandbox-api.polar.sh", access_token: ""
end
