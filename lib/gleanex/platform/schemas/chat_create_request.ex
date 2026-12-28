defmodule Gleanex.Platform.ChatCreateRequest do
  @moduledoc """
  Provides struct and type for a ChatCreateRequest
  """

  @type t :: %__MODULE__{
          conversation_id: String.t() | nil,
          input: String.t() | [map],
          model: Gleanex.Platform.ChatCreateRequestModel.t() | nil,
          reasoning_effort: Gleanex.Platform.ChatCreateRequestReasoningEffort.t() | nil,
          store: boolean | nil,
          stream: boolean | nil,
          text: Gleanex.Platform.ChatCreateRequestText.t() | nil
        }

  defstruct [:conversation_id, :input, :model, :reasoning_effort, :store, :stream, :text]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      conversation_id: :string,
      input: {:union, [:string, [:map]]},
      model: {Gleanex.Platform.ChatCreateRequestModel, :t},
      reasoning_effort: {Gleanex.Platform.ChatCreateRequestReasoningEffort, :t},
      store: :boolean,
      stream: :boolean,
      text: {Gleanex.Platform.ChatCreateRequestText, :t}
    ]
  end
end
