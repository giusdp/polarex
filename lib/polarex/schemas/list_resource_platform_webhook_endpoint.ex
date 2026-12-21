defmodule Polarex.ListResourcePlatformWebhookEndpoint do
  @moduledoc """
  Provides struct and type for a ListResourcePlatformWebhookEndpoint
  """

  @type t :: %__MODULE__{
          items: [Polarex.PlatformWebhookEndpoint.t()],
          pagination: Polarex.Pagination.t()
        }

  defstruct [:items, :pagination]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [items: [{Polarex.PlatformWebhookEndpoint, :t}], pagination: {Polarex.Pagination, :t}]
  end
end
