defmodule Gleanex.Platform.ChatStreamProgress do
  @moduledoc """
  Provides struct and type for a ChatStreamProgress
  """

  @type t :: %__MODULE__{
          conversation_id: String.t() | nil,
          response_id: String.t(),
          sequence_id: integer | nil,
          text: String.t(),
          type: String.t()
        }

  defstruct [:conversation_id, :response_id, :sequence_id, :text, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      conversation_id: :string,
      response_id: :string,
      sequence_id: :integer,
      text: :string,
      type: {:const, "RESPONSE_PROGRESS"}
    ]
  end
end
