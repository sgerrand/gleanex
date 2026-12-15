defmodule Gleanex.Platform.AgentRunMessageEvent do
  @moduledoc """
  Provides struct and type for a AgentRunMessageEvent
  """

  @type t :: %__MODULE__{
          data: Gleanex.Platform.AgentRunMessageEventData.t(),
          event: String.t(),
          id: String.t() | nil
        }

  defstruct [:data, :event, :id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      data: {Gleanex.Platform.AgentRunMessageEventData, :t},
      event: {:const, "message"},
      id: :string
    ]
  end
end
