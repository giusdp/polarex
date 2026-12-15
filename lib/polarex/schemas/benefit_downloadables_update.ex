defmodule Polarex.BenefitDownloadablesUpdate do
  @moduledoc """
  Provides struct and type for a BenefitDownloadablesUpdate
  """

  @type t :: %__MODULE__{
          description: String.t() | nil,
          external_id: String.t() | nil,
          metadata: map | nil,
          properties: Polarex.BenefitDownloadablesCreateProperties.t() | nil,
          type: String.t()
        }

  defstruct [:description, :external_id, :metadata, :properties, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      description: :string,
      external_id: :string,
      metadata: :map,
      properties: {Polarex.BenefitDownloadablesCreateProperties, :t},
      type: {:const, "downloadables"}
    ]
  end
end
