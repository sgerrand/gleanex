defmodule Gleanex.Platform.AgentRunMessageEventData do
  @moduledoc """
  Provides struct and type for a AgentRunMessageEventData
  """

  @type t :: %__MODULE__{messages: [Gleanex.Platform.AgentRunStreamMessage.t()]}

  defstruct [:messages]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [messages: [{Gleanex.Platform.AgentRunStreamMessage, :t}]]
  end
end
