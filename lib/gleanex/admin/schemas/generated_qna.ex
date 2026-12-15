defmodule Gleanex.Admin.GeneratedQna do
  @moduledoc """
  Provides struct and type for a GeneratedQna
  """

  @type t :: %__MODULE__{
          answer: String.t() | nil,
          cursor: String.t() | nil,
          followUpPrompts: [String.t()] | nil,
          followupActions: [Gleanex.Admin.FollowupAction.t()] | nil,
          question: String.t() | nil,
          ranges: [Gleanex.Admin.TextRange.t()] | nil,
          status: String.t() | nil,
          trackingToken: String.t() | nil
        }

  defstruct [
    :answer,
    :cursor,
    :followUpPrompts,
    :followupActions,
    :question,
    :ranges,
    :status,
    :trackingToken
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      answer: :string,
      cursor: :string,
      followUpPrompts: [:string],
      followupActions: [{Gleanex.Admin.FollowupAction, :t}],
      question: :string,
      ranges: [{Gleanex.Admin.TextRange, :t}],
      status:
        {:enum,
         [
           "COMPUTING",
           "DISABLED",
           "FAILED",
           "NO_ANSWER",
           "SKIPPED",
           "STREAMING",
           "SUCCEEDED",
           "TIMEOUT"
         ]},
      trackingToken: :string
    ]
  end
end
