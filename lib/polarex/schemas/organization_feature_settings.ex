defmodule Polarex.OrganizationFeatureSettings do
  @moduledoc """
  Provides struct and type for a OrganizationFeatureSettings
  """

  @type t :: %__MODULE__{
          catalog_versioning_enabled: boolean | nil,
          checkout_localization_enabled: boolean | nil,
          config_as_code_enabled: boolean | nil,
          dispute_auto_accept_enabled: boolean | nil,
          issue_funding_enabled: boolean | nil,
          merchant_migration_enabled: boolean | nil,
          off_session_charges_enabled: boolean | nil,
          overview_metrics: [String.t()] | nil,
          preview_access_enabled: boolean | nil,
          reducer_billing_enabled: boolean | nil,
          reducer_unique_meters_enabled: boolean | nil,
          reset_proration_behavior_enabled: boolean | nil,
          slack_benefit_enabled: boolean | nil,
          sso_enabled: boolean | nil
        }

  defstruct [
    :catalog_versioning_enabled,
    :checkout_localization_enabled,
    :config_as_code_enabled,
    :dispute_auto_accept_enabled,
    :issue_funding_enabled,
    :merchant_migration_enabled,
    :off_session_charges_enabled,
    :overview_metrics,
    :preview_access_enabled,
    :reducer_billing_enabled,
    :reducer_unique_meters_enabled,
    :reset_proration_behavior_enabled,
    :slack_benefit_enabled,
    :sso_enabled
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      catalog_versioning_enabled: :boolean,
      checkout_localization_enabled: :boolean,
      config_as_code_enabled: :boolean,
      dispute_auto_accept_enabled: :boolean,
      issue_funding_enabled: :boolean,
      merchant_migration_enabled: :boolean,
      off_session_charges_enabled: :boolean,
      overview_metrics: {:union, [[:string], :null]},
      preview_access_enabled: :boolean,
      reducer_billing_enabled: :boolean,
      reducer_unique_meters_enabled: :boolean,
      reset_proration_behavior_enabled: :boolean,
      slack_benefit_enabled: :boolean,
      sso_enabled: :boolean
    ]
  end
end
