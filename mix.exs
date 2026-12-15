defmodule Polarex.MixProject do
  use Mix.Project

  def project do
    [
      app: :polarex,
      version: "1.2.0",
      elixir: "~> 1.18",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases(),
      package: package(),
      docs: docs(),
      name: "Polarex",
      source_url: "https://github.com/giusdp/polarex",
      homepage_url: "https://github.com/giusdp/polarex",
      description: """
      Elixir SDK for Polar.sh.
      """
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp package do
    [
      maintainers: ["Giuseppe De Palma"],
      licenses: ["MIT"],
      links: %{
        GitHub: "https://github.com/giusdp/polarex"
      },
      files: files()
    ]
  end

  defp files do
    ~w(lib .formatter.exs mix.exs README* LICENSE*)
  end

  defp docs do
    [
      main: "readme",
      extras: ["README.md"],
      source_ref: "main",
      source_url: "https://github.com/giusdp/polarex"
    ]
  end

  defp deps do
    [
      {:req, "~> 0.7"},
      {:telemetry, "~> 1.4"},
      {:plug, "~> 1.20", only: :test},
      {:oapi_generator, "~> 0.4.0", only: :dev, runtime: false},
      {:styler, "~> 1.12", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.40", only: :dev, runtime: false}
    ]
  end

  # The SDK maintenance tasks in dev/ are not compiled into the Hex package.
  defp elixirc_paths(:dev), do: ["lib", "dev"]
  defp elixirc_paths(_env), do: ["lib"]

  defp aliases do
    [
      # mix sdk.build [VERSION | --current]: fetch the spec, then regenerate.
      "sdk.build": fn args ->
        Mix.Task.run("spec.sync", args)
        Mix.Task.run("sdk.gen")
      end
    ]
  end
end
