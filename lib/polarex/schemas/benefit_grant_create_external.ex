defmodule Polarex.BenefitGrantCreateExternal do
  @moduledoc """
  Provides struct and type for a BenefitGrantCreateExternal
  """

  @type t :: %__MODULE__{
          external_benefit_id: String.t(),
          external_customer_id: String.t(),
          external_member_id: String.t() | nil,
          organization_id: String.t() | nil
        }

  defstruct [:external_benefit_id, :external_customer_id, :external_member_id, :organization_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      external_benefit_id: :string,
      external_customer_id: :string,
      external_member_id: {:union, [:string, :null]},
      organization_id: {:union, [{:string, "uuid4"}, :null]}
    ]
  end
end
