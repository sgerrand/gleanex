defmodule Gleanex.Admin.ListGuardrailsViolationsExportsResponse do
  @moduledoc """
  Provides struct and type for a ListGuardrailsViolationsExportsResponse
  """

  @type t :: %__MODULE__{exports: [Gleanex.Admin.GuardrailsViolationsExport.t()] | nil}

  defstruct [:exports]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [exports: [{Gleanex.Admin.GuardrailsViolationsExport, :t}]]
  end
end
