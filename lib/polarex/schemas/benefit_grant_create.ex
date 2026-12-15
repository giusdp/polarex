defmodule Polarex.BenefitGrantCreate do
  @moduledoc """
  Provides struct and type for a BenefitGrantCreate
  """

  @type t :: %__MODULE__{
          benefit_id: String.t(),
          customer_id: String.t(),
          member_id: String.t() | nil
        }

  defstruct [:benefit_id, :customer_id, :member_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      benefit_id: {:string, "uuid4"},
      customer_id: {:string, "uuid4"},
      member_id: {:union, [{:string, "uuid4"}, :null]}
    ]
  end
end
