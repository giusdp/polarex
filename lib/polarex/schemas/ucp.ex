defmodule Polarex.UCP do
  @moduledoc """
  Provides struct and type for a UCP
  """

  @type t :: %__MODULE__{payment_handlers: map, version: String.t()}

  defstruct [:payment_handlers, :version]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [payment_handlers: :map, version: :string]
  end
end
