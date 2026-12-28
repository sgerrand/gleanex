defmodule Gleanex.Platform.UsagePoolNotifyAction do
  @moduledoc """
  Provides struct and type for a UsagePoolNotifyAction
  """

  @type t :: %__MODULE__{at_percent: number, type: String.t()}

  defstruct [:at_percent, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [at_percent: {:number, "float"}, type: {:const, "NOTIFY"}]
  end
end
