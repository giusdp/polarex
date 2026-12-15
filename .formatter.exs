# Used by "mix format"
[
  plugins: [Styler],
  inputs: [
    "{mix,.formatter}.exs",
    "{config,dev,test}/**/*.{ex,exs}",
    "lib/*.{ex,exs}",
    "lib/polarex/*.{ex,exs}",
    "lib/polarex/support/**/*.{ex,exs}"
  ],
  # Generated code keeps the plain formatter, so a regeneration stays formatted.
  subdirectories: ["lib/polarex/operations", "lib/polarex/schemas", "lib/polarex/webhook"]
]
