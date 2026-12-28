defmodule Gleanex.Platform.AgentVersion do
  @moduledoc """
  Provides struct and type for a AgentVersion
  """

  @type t :: %__MODULE__{
          created_at: DateTime.t(),
          display_name: String.t(),
          version_id: String.t()
        }

  defstruct [:created_at, :display_name, :version_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [created_at: {:string, "date-time"}, display_name: :string, version_id: :string]
  end
end
