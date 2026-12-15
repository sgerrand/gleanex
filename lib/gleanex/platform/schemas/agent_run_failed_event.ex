defmodule Gleanex.Platform.AgentRunFailedEvent do
  @moduledoc """
  Provides struct and type for a AgentRunFailedEvent
  """

  @type t :: %__MODULE__{
          data: Gleanex.Platform.AgentRunFailedEventData.t(),
          event: String.t(),
          id: String.t() | nil
        }

  defstruct [:data, :event, :id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      data: {Gleanex.Platform.AgentRunFailedEventData, :t},
      event: {:const, "run.failed"},
      id: :string
    ]
  end
end
