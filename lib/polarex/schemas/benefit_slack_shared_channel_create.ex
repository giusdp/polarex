defmodule Polarex.BenefitSlackSharedChannelCreate do
  @moduledoc """
  Provides struct and type for a BenefitSlackSharedChannelCreate
  """

  @type t :: %__MODULE__{
          description: String.t(),
          external_id: String.t() | nil,
          metadata: map | nil,
          organization_id: String.t() | nil,
          properties: Polarex.BenefitSlackSharedChannelCreateProperties.t(),
          type: String.t(),
          visibility: String.t() | nil
        }

  defstruct [
    :description,
    :external_id,
    :metadata,
    :organization_id,
    :properties,
    :type,
    :visibility
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      description: :string,
      external_id: :string,
      metadata: :map,
      organization_id: {:union, [{:string, "uuid4"}, :null]},
      properties: {Polarex.BenefitSlackSharedChannelCreateProperties, :t},
      type: {:const, "slack_shared_channel"},
      visibility: {:union, [{:enum, ["draft", "private", "public"]}, :null]}
    ]
  end
end
