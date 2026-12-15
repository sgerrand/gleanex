defmodule Gleanex.Platform.AgentRunStreamMessage do
  @moduledoc """
  Provides struct and type for a AgentRunStreamMessage
  """

  @type t :: %__MODULE__{content: [Gleanex.Platform.MessageTextBlock.t()] | nil, role: String.t()}

  defstruct [:content, :role]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [content: [{Gleanex.Platform.MessageTextBlock, :t}], role: {:enum, ["USER", "GLEAN_AI"]}]
  end
end
