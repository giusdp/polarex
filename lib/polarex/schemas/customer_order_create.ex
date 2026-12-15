defmodule Polarex.CustomerOrderCreate do
  @moduledoc """
  Provides struct and type for a CustomerOrderCreate
  """

  @type t :: %__MODULE__{subscription_id: String.t()}

  defstruct [:subscription_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [subscription_id: {:string, "uuid4"}]
  end
end
