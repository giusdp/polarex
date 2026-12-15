defmodule Polarex.DisputeEvidenceRequirement do
  @moduledoc """
  Provides struct and type for a DisputeEvidenceRequirement
  """

  @type t :: %__MODULE__{field: String.t(), kind: String.t(), source: String.t()}

  defstruct [:field, :kind, :source]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      field:
        {:enum,
         [
           "access_activity_log",
           "cancellation_policy",
           "cancellation_policy_disclosure",
           "cancellation_rebuttal",
           "customer_communication",
           "customer_email_address",
           "customer_name",
           "customer_purchase_ip",
           "duplicate_charge_documentation",
           "duplicate_charge_explanation",
           "product_description",
           "refund_policy",
           "refund_policy_disclosure",
           "refund_refusal_explanation",
           "uncategorized_file",
           "uncategorized_text"
         ]},
      kind: {:enum, ["text", "file"]},
      source: {:enum, ["merchant", "platform"]}
    ]
  end
end
