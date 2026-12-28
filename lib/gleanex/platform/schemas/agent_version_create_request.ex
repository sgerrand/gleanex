defmodule Gleanex.Platform.AgentVersionCreateRequest do
  @moduledoc """
  Provides struct and type for a AgentVersionCreateRequest
  """

  @type t :: %__MODULE__{agent: Gleanex.Platform.AgentCreateRequest.t(), display_name: String.t()}

  defstruct [:agent, :display_name]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [agent: {Gleanex.Platform.AgentCreateRequest, :t}, display_name: :string]
  end
end
