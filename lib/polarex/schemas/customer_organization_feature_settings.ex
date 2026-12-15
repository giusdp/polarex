defmodule Polarex.CustomerOrganizationFeatureSettings do
  @moduledoc """
  Provides struct and type for a CustomerOrganizationFeatureSettings
  """

  @type t :: %__MODULE__{checkout_localization_enabled: boolean | nil}

  defstruct [:checkout_localization_enabled]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [checkout_localization_enabled: :boolean]
  end
end
