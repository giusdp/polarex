defmodule Polarex.AuthorizeOrganization do
  @moduledoc """
  Provides struct and type for a AuthorizeOrganization
  """

  @type t :: %__MODULE__{
          avatar_url: String.t() | nil,
          display_name: String.t(),
          id: String.t(),
          name: String.t() | nil,
          slug: String.t() | nil
        }

  defstruct [:avatar_url, :display_name, :id, :name, :slug]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      avatar_url: {:union, [:string, :null]},
      display_name: :string,
      id: {:string, "uuid4"},
      name: {:union, [:string, :null]},
      slug: {:union, [:string, :null]}
    ]
  end
end
