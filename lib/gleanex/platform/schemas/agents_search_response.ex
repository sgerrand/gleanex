defmodule Gleanex.Platform.AgentsSearchResponse do
  @moduledoc """
  Provides struct and type for a AgentsSearchResponse
  """

  @type t :: %__MODULE__{
          agents: [Gleanex.Platform.Agent.t()],
          has_more: boolean,
          next_cursor: String.t() | nil,
          request_id: String.t(),
          results: [Gleanex.Platform.Agent.t()] | nil
        }

  defstruct [:agents, :has_more, :next_cursor, :request_id, :results]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      agents: [{Gleanex.Platform.Agent, :t}],
      has_more: :boolean,
      next_cursor: {:union, [:string, :null]},
      request_id: :string,
      results: [{Gleanex.Platform.Agent, :t}]
    ]
  end
end
