defmodule Gleanex.Platform.ChatStreamOutputTextDelta do
  @moduledoc """
  Provides struct and type for a ChatStreamOutputTextDelta
  """

  @type t :: %__MODULE__{
          conversation_id: String.t() | nil,
          delta: String.t(),
          response_id: String.t(),
          sequence_id: integer | nil,
          type: String.t()
        }

  defstruct [:conversation_id, :delta, :response_id, :sequence_id, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      conversation_id: :string,
      delta: :string,
      response_id: :string,
      sequence_id: :integer,
      type: {:const, "RESPONSE_OUTPUT_TEXT_DELTA"}
    ]
  end
end
