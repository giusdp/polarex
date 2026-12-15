defmodule Polarex.ExistingProductPrice do
  @moduledoc """
  Provides struct and type for a ExistingProductPrice
  """

  @type t :: %__MODULE__{id: String.t()}

  defstruct [:id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [id: {:string, "uuid4"}]
  end
end
