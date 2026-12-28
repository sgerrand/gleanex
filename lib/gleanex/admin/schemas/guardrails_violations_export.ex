defmodule Gleanex.Admin.GuardrailsViolationsExport do
  @moduledoc """
  Provides struct and type for a GuardrailsViolationsExport
  """

  @type t :: %__MODULE__{
          createdBy: Gleanex.Admin.Person.t() | nil,
          endTime: DateTime.t() | nil,
          fileName: String.t() | nil,
          filters: Gleanex.Admin.AgentGuardrailsViolationFilters.t() | nil,
          id: String.t() | nil,
          sizeBytes: integer | nil,
          startTime: DateTime.t() | nil,
          status: String.t() | nil
        }

  defstruct [:createdBy, :endTime, :fileName, :filters, :id, :sizeBytes, :startTime, :status]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      createdBy: {Gleanex.Admin.Person, :t},
      endTime: {:string, "date-time"},
      fileName: :string,
      filters: {Gleanex.Admin.AgentGuardrailsViolationFilters, :t},
      id: :string,
      sizeBytes: {:integer, "int64"},
      startTime: {:string, "date-time"},
      status: {:enum, ["PENDING", "IN_PROGRESS", "COMPLETED", "FAILED"]}
    ]
  end
end
