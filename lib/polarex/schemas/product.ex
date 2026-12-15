defmodule Polarex.Product do
  @moduledoc """
  Provides struct and type for a Product
  """

  @type t :: %__MODULE__{
          attached_custom_fields: [Polarex.AttachedCustomField.t()],
          benefits: [
            Polarex.BenefitCustom.t()
            | Polarex.BenefitDiscord.t()
            | Polarex.BenefitDownloadables.t()
            | Polarex.BenefitFeatureFlag.t()
            | Polarex.BenefitGitHubRepository.t()
            | Polarex.BenefitLicenseKeys.t()
            | Polarex.BenefitMeterCredit.t()
            | Polarex.BenefitSlackSharedChannel.t()
          ],
          catalog_id: String.t() | nil,
          created_at: DateTime.t(),
          description: String.t() | nil,
          external_id: String.t() | nil,
          id: String.t(),
          is_archived: boolean,
          is_current: boolean,
          is_deletable: boolean,
          is_recurring: boolean,
          medias: [Polarex.ProductMediaFileRead.t()],
          metadata: map,
          meter_interval: String.t() | nil,
          meter_interval_count: integer | nil,
          modified_at: DateTime.t() | nil,
          name: String.t(),
          organization_id: String.t(),
          prices: [map],
          recurring_interval: String.t() | nil,
          recurring_interval_count: integer | nil,
          trial_interval: String.t() | nil,
          trial_interval_count: integer | nil,
          trial_payment_setup_required: boolean,
          visibility: String.t()
        }

  defstruct [
    :attached_custom_fields,
    :benefits,
    :catalog_id,
    :created_at,
    :description,
    :external_id,
    :id,
    :is_archived,
    :is_current,
    :is_deletable,
    :is_recurring,
    :medias,
    :metadata,
    :meter_interval,
    :meter_interval_count,
    :modified_at,
    :name,
    :organization_id,
    :prices,
    :recurring_interval,
    :recurring_interval_count,
    :trial_interval,
    :trial_interval_count,
    :trial_payment_setup_required,
    :visibility
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      attached_custom_fields: [{Polarex.AttachedCustomField, :t}],
      benefits: [
        union: [
          {Polarex.BenefitCustom, :t},
          {Polarex.BenefitDiscord, :t},
          {Polarex.BenefitDownloadables, :t},
          {Polarex.BenefitFeatureFlag, :t},
          {Polarex.BenefitGitHubRepository, :t},
          {Polarex.BenefitLicenseKeys, :t},
          {Polarex.BenefitMeterCredit, :t},
          {Polarex.BenefitSlackSharedChannel, :t}
        ]
      ],
      catalog_id: {:union, [{:string, "uuid4"}, :null]},
      created_at: {:string, "date-time"},
      description: {:union, [:string, :null]},
      external_id: {:union, [:string, :null]},
      id: {:string, "uuid4"},
      is_archived: :boolean,
      is_current: :boolean,
      is_deletable: :boolean,
      is_recurring: :boolean,
      medias: [{Polarex.ProductMediaFileRead, :t}],
      metadata: :map,
      meter_interval: {:union, [{:enum, ["day", "week", "month", "year"]}, :null]},
      meter_interval_count: {:union, [:integer, :null]},
      modified_at: {:union, [{:string, "date-time"}, :null]},
      name: :string,
      organization_id: {:string, "uuid4"},
      prices: [:map],
      recurring_interval: {:union, [{:enum, ["day", "week", "month", "year"]}, :null]},
      recurring_interval_count: {:union, [:integer, :null]},
      trial_interval: {:union, [{:enum, ["day", "week", "month", "year"]}, :null]},
      trial_interval_count: {:union, [:integer, :null]},
      trial_payment_setup_required: :boolean,
      visibility: {:enum, ["draft", "private", "public"]}
    ]
  end
end
