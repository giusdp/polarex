defmodule Polarex.BenefitSlackSharedChannel do
  @moduledoc """
  Provides struct and type for a BenefitSlackSharedChannel
  """

  @type t :: %__MODULE__{
          catalog_id: String.t() | nil,
          created_at: DateTime.t(),
          deletable: boolean,
          description: String.t(),
          external_id: String.t() | nil,
          id: String.t(),
          is_current: boolean,
          is_deleted: boolean,
          metadata: map,
          modified_at: DateTime.t() | nil,
          organization_id: String.t(),
          properties: Polarex.BenefitSlackSharedChannelProperties.t(),
          selectable: boolean,
          type: String.t(),
          visibility: String.t(),
          visibility_configurable: boolean
        }

  defstruct [
    :catalog_id,
    :created_at,
    :deletable,
    :description,
    :external_id,
    :id,
    :is_current,
    :is_deleted,
    :metadata,
    :modified_at,
    :organization_id,
    :properties,
    :selectable,
    :type,
    :visibility,
    :visibility_configurable
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      catalog_id: {:union, [{:string, "uuid4"}, :null]},
      created_at: {:string, "date-time"},
      deletable: :boolean,
      description: :string,
      external_id: {:union, [:string, :null]},
      id: {:string, "uuid4"},
      is_current: :boolean,
      is_deleted: :boolean,
      metadata: :map,
      modified_at: {:union, [{:string, "date-time"}, :null]},
      organization_id: {:string, "uuid4"},
      properties: {Polarex.BenefitSlackSharedChannelProperties, :t},
      selectable: :boolean,
      type: {:const, "slack_shared_channel"},
      visibility: {:enum, ["draft", "private", "public"]},
      visibility_configurable: :boolean
    ]
  end
end
