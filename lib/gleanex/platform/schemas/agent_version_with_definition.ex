defmodule Gleanex.Platform.AgentVersionWithDefinition do
  @moduledoc """
  Provides struct and type for a AgentVersionWithDefinition
  """

  @type t :: %__MODULE__{
          agent: Gleanex.Platform.Agent.t() | nil,
          created_at: DateTime.t() | nil,
          display_name: String.t() | nil,
          version_id: String.t() | nil
        }

  defstruct [:agent, :created_at, :display_name, :version_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      agent: {Gleanex.Platform.Agent, :t},
      created_at: {:string, "date-time"},
      display_name: :string,
      version_id: :string
    ]
  end
end
