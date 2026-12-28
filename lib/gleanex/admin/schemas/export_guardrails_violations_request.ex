defmodule Gleanex.Admin.ExportGuardrailsViolationsRequest do
  @moduledoc """
  Provides struct and type for a ExportGuardrailsViolationsRequest
  """

  @type t :: %__MODULE__{
          fileName: String.t(),
          filters: Gleanex.Admin.AgentGuardrailsViolationFilters.t() | nil,
          includeFields: [String.t()] | nil
        }

  defstruct [:fileName, :filters, :includeFields]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      fileName: :string,
      filters: {Gleanex.Admin.AgentGuardrailsViolationFilters, :t},
      includeFields: [:string]
    ]
  end
end
