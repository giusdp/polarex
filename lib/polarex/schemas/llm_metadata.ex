defmodule Polarex.LLMMetadata do
  @moduledoc """
  Provides struct and type for a LLMMetadata
  """

  @type t :: %__MODULE__{
          cache_read_input_tokens: integer | nil,
          cache_write_1_h_input_tokens: integer | nil,
          cache_write_input_tokens: integer | nil,
          cached_input_tokens: integer | nil,
          input_tokens: integer,
          model: String.t(),
          output_tokens: integer,
          prompt: String.t() | nil,
          reasoning_output_tokens: integer | nil,
          response: String.t() | nil,
          total_tokens: integer,
          uncached_input_tokens: integer | nil,
          vendor: String.t()
        }

  defstruct [
    :cache_read_input_tokens,
    :cache_write_1_h_input_tokens,
    :cache_write_input_tokens,
    :cached_input_tokens,
    :input_tokens,
    :model,
    :output_tokens,
    :prompt,
    :reasoning_output_tokens,
    :response,
    :total_tokens,
    :uncached_input_tokens,
    :vendor
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      cache_read_input_tokens: :integer,
      cache_write_1_h_input_tokens: :integer,
      cache_write_input_tokens: :integer,
      cached_input_tokens: :integer,
      input_tokens: :integer,
      model: :string,
      output_tokens: :integer,
      prompt: {:union, [:string, :null]},
      reasoning_output_tokens: :integer,
      response: {:union, [:string, :null]},
      total_tokens: :integer,
      uncached_input_tokens: :integer,
      vendor: :string
    ]
  end
end
