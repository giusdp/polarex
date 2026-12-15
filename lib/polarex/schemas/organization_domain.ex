defmodule Polarex.OrganizationDomain do
  @moduledoc """
  Provides struct and type for a OrganizationDomain
  """

  @type t :: %__MODULE__{
          created_at: DateTime.t(),
          domain: String.t(),
          id: String.t(),
          modified_at: DateTime.t() | nil,
          verification_record_name: String.t(),
          verification_record_value: String.t() | nil,
          verified_at: DateTime.t() | nil
        }

  defstruct [
    :created_at,
    :domain,
    :id,
    :modified_at,
    :verification_record_name,
    :verification_record_value,
    :verified_at
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      created_at: {:string, "date-time"},
      domain: :string,
      id: {:string, "uuid4"},
      modified_at: {:union, [{:string, "date-time"}, :null]},
      verification_record_name: :string,
      verification_record_value: {:union, [:string, :null]},
      verified_at: {:union, [{:string, "date-time"}, :null]}
    ]
  end
end
