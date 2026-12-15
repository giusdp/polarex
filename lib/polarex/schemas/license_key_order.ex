defmodule Polarex.LicenseKeyOrder do
  @moduledoc """
  Provides struct and type for a LicenseKeyOrder
  """

  @type t :: %__MODULE__{
          created_at: DateTime.t(),
          id: String.t(),
          paid: boolean,
          status: String.t()
        }

  defstruct [:created_at, :id, :paid, :status]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      created_at: {:string, "date-time"},
      id: {:string, "uuid4"},
      paid: :boolean,
      status: {:enum, ["draft", "pending", "paid", "refunded", "partially_refunded", "void"]}
    ]
  end
end
