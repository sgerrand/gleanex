defmodule Gleanex.Platform.AgentRunSummary do
  @moduledoc """
  Provides struct and type for a AgentRunSummary
  """

  @type t :: %__MODULE__{
          agent_id: String.t(),
          created_at: DateTime.t(),
          ended_at: DateTime.t() | nil,
          run_id: String.t(),
          state: String.t(),
          triggered_by: String.t() | nil
        }

  defstruct [:agent_id, :created_at, :ended_at, :run_id, :state, :triggered_by]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      agent_id: :string,
      created_at: {:string, "date-time"},
      ended_at: {:string, "date-time"},
      run_id: :string,
      state:
        {:enum,
         [
           "QUEUED",
           "RUNNING",
           "REQUIRES_INPUT",
           "SUCCEEDED",
           "FAILED",
           "CANCELLING",
           "CANCELLED",
           "EXPIRED"
         ]},
      triggered_by: {:enum, ["MANUAL", "SCHEDULE", "CONTENT_CHANGE", "CONTENT_SCHEDULE"]}
    ]
  end
end
