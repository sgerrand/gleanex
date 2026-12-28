defmodule Gleanex.Platform.UsageDepartmentPool do
  @moduledoc """
  Provides struct and type for a UsageDepartmentPool
  """

  @type t :: %__MODULE__{department_id: String.t()}

  defstruct [:department_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [department_id: :string]
  end
end
