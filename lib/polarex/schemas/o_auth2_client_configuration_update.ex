defmodule Polarex.OAuth2ClientConfigurationUpdate do
  @moduledoc """
  Provides struct and type for a OAuth2ClientConfigurationUpdate
  """

  @type t :: %__MODULE__{
          client_id: String.t(),
          client_name: String.t(),
          client_uri: String.t() | nil,
          default_sub_type: String.t() | nil,
          grant_types: [String.t()] | nil,
          id_token_signed_response_alg: String.t() | nil,
          logo_uri: String.t() | nil,
          policy_uri: String.t() | nil,
          redirect_uris: [String.t()],
          response_types: [String.t()] | nil,
          scope: String.t() | nil,
          token_endpoint_auth_method: String.t() | nil,
          tos_uri: String.t() | nil
        }

  defstruct [
    :client_id,
    :client_name,
    :client_uri,
    :default_sub_type,
    :grant_types,
    :id_token_signed_response_alg,
    :logo_uri,
    :policy_uri,
    :redirect_uris,
    :response_types,
    :scope,
    :token_endpoint_auth_method,
    :tos_uri
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      client_id: :string,
      client_name: :string,
      client_uri: {:union, [:string, :null]},
      default_sub_type: {:enum, ["user", "organization"]},
      grant_types: [enum: ["authorization_code", "refresh_token"]],
      id_token_signed_response_alg: {:enum, ["RS256", "ES256"]},
      logo_uri: {:union, [{:string, "uri"}, :null]},
      policy_uri: {:union, [{:string, "uri"}, :null]},
      redirect_uris: [string: "uri"],
      response_types: [const: "code"],
      scope: :string,
      token_endpoint_auth_method: {:enum, ["client_secret_basic", "client_secret_post", "none"]},
      tos_uri: {:union, [{:string, "uri"}, :null]}
    ]
  end
end
