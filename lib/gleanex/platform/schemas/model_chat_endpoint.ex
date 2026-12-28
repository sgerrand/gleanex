defmodule Gleanex.Platform.ModelChatEndpoint do
  @moduledoc """
  Provides struct and type for a ModelChatEndpoint
  """

  @type t :: %__MODULE__{reasoning_efforts: [String.t()], structured_output: boolean | nil}

  defstruct [:reasoning_efforts, :structured_output]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      reasoning_efforts: [enum: ["NONE", "MINIMAL", "LOW", "MEDIUM", "HIGH", "XHIGH", "MAX"]],
      structured_output: :boolean
    ]
  end
end
