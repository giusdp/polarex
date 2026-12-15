defmodule Polarex.CustomFieldCheckbox do
  @moduledoc """
  Provides struct and type for a CustomFieldCheckbox
  """

  @type t :: %__MODULE__{
          catalog_id: String.t() | nil,
          created_at: DateTime.t(),
          id: String.t(),
          is_current: boolean,
          metadata: map,
          modified_at: DateTime.t() | nil,
          name: String.t(),
          organization_id: String.t(),
          properties: Polarex.CustomFieldCheckboxProperties.t(),
          slug: String.t(),
          type: String.t()
        }

  defstruct [
    :catalog_id,
    :created_at,
    :id,
    :is_current,
    :metadata,
    :modified_at,
    :name,
    :organization_id,
    :properties,
    :slug,
    :type
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      catalog_id: {:union, [{:string, "uuid4"}, :null]},
      created_at: {:string, "date-time"},
      id: {:string, "uuid4"},
      is_current: :boolean,
      metadata: :map,
      modified_at: {:union, [{:string, "date-time"}, :null]},
      name: :string,
      organization_id: {:string, "uuid4"},
      properties: {Polarex.CustomFieldCheckboxProperties, :t},
      slug: :string,
      type: {:const, "checkbox"}
    ]
  end
end
