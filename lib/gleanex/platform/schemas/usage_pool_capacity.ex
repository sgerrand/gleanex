defmodule Gleanex.Platform.UsagePoolCapacity do
  @moduledoc """
  Provides struct and type for a UsagePoolCapacity
  """

  @type t :: %__MODULE__{max_count: integer, used_count: integer}

  defstruct [:max_count, :used_count]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [max_count: :integer, used_count: :integer]
  end
end
