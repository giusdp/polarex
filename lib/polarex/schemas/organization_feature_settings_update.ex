defmodule Polarex.OrganizationFeatureSettingsUpdate do
  @moduledoc """
  Provides struct and type for a OrganizationFeatureSettingsUpdate
  """

  @type t :: %__MODULE__{
          checkout_localization_enabled: boolean | nil,
          overview_metrics: [String.t()] | nil
        }

  defstruct [:checkout_localization_enabled, :overview_metrics]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [checkout_localization_enabled: :boolean, overview_metrics: [:string]]
  end
end
