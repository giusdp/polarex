defmodule Polarex.PaymentRecoveryOrder do
  @moduledoc """
  Provides struct and type for a PaymentRecoveryOrder
  """

  @type t :: %__MODULE__{
          currency: String.t(),
          due_amount: integer,
          payment_processor_metadata: map,
          status: String.t(),
          type: String.t()
        }

  defstruct [:currency, :due_amount, :payment_processor_metadata, :status, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      currency: :string,
      due_amount: :integer,
      payment_processor_metadata: :map,
      status: {:enum, ["draft", "pending", "paid", "refunded", "partially_refunded", "void"]},
      type: {:const, "payment_recovery_order"}
    ]
  end
end
