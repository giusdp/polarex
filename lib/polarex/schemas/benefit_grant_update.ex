defmodule Polarex.BenefitGrantUpdate do
  @moduledoc """
  Provides struct and type for a BenefitGrantUpdate
  """

  @type t :: %__MODULE__{manually_revoked_at: nil}

  defstruct [:manually_revoked_at]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [manually_revoked_at: :null]
  end
end
