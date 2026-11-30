defmodule Gleanex.Platform.AgentRunFailedEventData do
  @moduledoc """
  Provides struct and type for a AgentRunFailedEventData
  """

  @type t :: %__MODULE__{error: Gleanex.Platform.ProblemDetail.t()}

  defstruct [:error]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [error: {Gleanex.Platform.ProblemDetail, :t}]
  end
end
