defmodule Polarex.CustomerSession do
  @moduledoc """
  Provides struct and type for a CustomerSession
  """

  @type t :: %__MODULE__{
          created_at: DateTime.t(),
          customer: Polarex.CustomerIndividual.t() | Polarex.CustomerTeam.t(),
          customer_id: String.t(),
          customer_portal_url: String.t(),
          expires_at: DateTime.t(),
          id: String.t(),
          modified_at: DateTime.t() | nil,
          return_url: String.t() | nil,
          token: String.t()
        }

  defstruct [
    :created_at,
    :customer,
    :customer_id,
    :customer_portal_url,
    :expires_at,
    :id,
    :modified_at,
    :return_url,
    :token
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      created_at: {:string, "date-time"},
      customer: {:union, [{Polarex.CustomerIndividual, :t}, {Polarex.CustomerTeam, :t}]},
      customer_id: {:string, "uuid4"},
      customer_portal_url: :string,
      expires_at: {:string, "date-time"},
      id: {:string, "uuid4"},
      modified_at: {:union, [{:string, "date-time"}, :null]},
      return_url: {:union, [:string, :null]},
      token: :string
    ]
  end
end
