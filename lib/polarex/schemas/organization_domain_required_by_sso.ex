defmodule Polarex.OrganizationDomainRequiredBySSO do
  @moduledoc """
  Provides struct and type for a OrganizationDomainRequiredBySSO
  """

  @type t :: %__MODULE__{detail: String.t(), error: String.t()}

  defstruct [:detail, :error]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [detail: :string, error: {:const, "OrganizationDomainRequiredBySSO"}]
  end
end
