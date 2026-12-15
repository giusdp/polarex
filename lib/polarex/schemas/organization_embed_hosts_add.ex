defmodule Polarex.OrganizationEmbedHostsAdd do
  @moduledoc """
  Provides struct and type for a OrganizationEmbedHostsAdd
  """

  @type t :: %__MODULE__{hosts: [String.t()]}

  defstruct [:hosts]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [hosts: [:string]]
  end
end
