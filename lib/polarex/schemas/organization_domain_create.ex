defmodule Polarex.OrganizationDomainCreate do
  @moduledoc """
  Provides struct and type for a OrganizationDomainCreate
  """

  @type t :: %__MODULE__{domain: String.t()}

  defstruct [:domain]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [domain: :string]
  end
end
