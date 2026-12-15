defmodule Polarex.CustomerStateBenefitGrant do
  @moduledoc """
  Provides struct and type for a CustomerStateBenefitGrant
  """

  @type t :: %__MODULE__{
          benefit_id: String.t(),
          benefit_metadata: map,
          benefit_type: String.t(),
          created_at: DateTime.t(),
          external_benefit_id: String.t() | nil,
          external_member_id: String.t() | nil,
          granted_at: DateTime.t(),
          id: String.t(),
          member_id: String.t() | nil,
          modified_at: DateTime.t() | nil,
          properties:
            map
            | Polarex.BenefitGrantDiscordProperties.t()
            | Polarex.BenefitGrantDownloadablesProperties.t()
            | Polarex.BenefitGrantGitHubRepositoryProperties.t()
            | Polarex.BenefitGrantLicenseKeysProperties.t()
            | Polarex.BenefitGrantSlackSharedChannelProperties.t()
        }

  defstruct [
    :benefit_id,
    :benefit_metadata,
    :benefit_type,
    :created_at,
    :external_benefit_id,
    :external_member_id,
    :granted_at,
    :id,
    :member_id,
    :modified_at,
    :properties
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      benefit_id: {:string, "uuid4"},
      benefit_metadata: :map,
      benefit_type:
        {:enum,
         [
           "custom",
           "discord",
           "github_repository",
           "downloadables",
           "license_keys",
           "meter_credit",
           "feature_flag",
           "slack_shared_channel"
         ]},
      created_at: {:string, "date-time"},
      external_benefit_id: {:union, [:string, :null]},
      external_member_id: {:union, [:string, :null]},
      granted_at: {:string, "date-time"},
      id: {:string, "uuid4"},
      member_id: {:union, [{:string, "uuid4"}, :null]},
      modified_at: {:union, [{:string, "date-time"}, :null]},
      properties:
        {:union,
         [
           :map,
           {Polarex.BenefitGrantDiscordProperties, :t},
           {Polarex.BenefitGrantDownloadablesProperties, :t},
           {Polarex.BenefitGrantGitHubRepositoryProperties, :t},
           {Polarex.BenefitGrantLicenseKeysProperties, :t},
           {Polarex.BenefitGrantSlackSharedChannelProperties, :t}
         ]}
    ]
  end
end
