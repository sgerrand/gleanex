defmodule Gleanex.Admin.AgentGuardrailsViolationFiltersTimeFilter do
  @moduledoc """
  Provides struct and type for a AgentGuardrailsViolationFiltersTimeFilter
  """

  @type t :: %__MODULE__{from: DateTime.t() | nil, to: DateTime.t() | nil}

  defstruct [:from, :to]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [from: {:string, "date-time"}, to: {:string, "date-time"}]
  end
end
