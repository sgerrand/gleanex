defmodule Gleanex.Platform.ModelEndpoints do
  @moduledoc """
  Provides struct and type for a ModelEndpoints
  """

  @type t :: %__MODULE__{chat: Gleanex.Platform.ModelChatEndpoint.t() | nil}

  defstruct [:chat]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [chat: {Gleanex.Platform.ModelChatEndpoint, :t}]
  end
end
