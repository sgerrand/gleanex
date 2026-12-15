defmodule Gleanex.Admin.StructuredResult do
  @moduledoc """
  Provides struct and type for a StructuredResult
  """

  @type t :: %__MODULE__{
          answer: Gleanex.Admin.Answer.t() | nil,
          app: Gleanex.Admin.AppResult.t() | nil,
          chat: Gleanex.Admin.ChatMetadata.t() | nil,
          code: Gleanex.Admin.Code.t() | nil,
          collection: Gleanex.Admin.Collection.t() | nil,
          customEntity: Gleanex.Admin.CustomEntity.t() | nil,
          customer: Gleanex.Admin.Customer.t() | nil,
          disambiguation: Gleanex.Admin.Disambiguation.t() | nil,
          document: Gleanex.Admin.Document.t() | nil,
          extractedQnA: Gleanex.Admin.ExtractedQnA.t() | nil,
          generatedQna: Gleanex.Admin.GeneratedQna.t() | nil,
          meeting: Gleanex.Admin.Meeting.t() | nil,
          person: Gleanex.Admin.Person.t() | nil,
          prominence: String.t() | nil,
          querySuggestions: Gleanex.Admin.QuerySuggestionList.t() | nil,
          relatedDocuments: [Gleanex.Admin.RelatedDocuments.t()] | nil,
          relatedQuestion: Gleanex.Admin.RelatedQuestion.t() | nil,
          shortcut: Gleanex.Admin.Shortcut.t() | nil,
          snippets: [Gleanex.Admin.SearchResultSnippet.t()] | nil,
          source: String.t() | nil,
          team: Gleanex.Admin.Team.t() | nil,
          trackingToken: String.t() | nil
        }

  defstruct [
    :answer,
    :app,
    :chat,
    :code,
    :collection,
    :customEntity,
    :customer,
    :disambiguation,
    :document,
    :extractedQnA,
    :generatedQna,
    :meeting,
    :person,
    :prominence,
    :querySuggestions,
    :relatedDocuments,
    :relatedQuestion,
    :shortcut,
    :snippets,
    :source,
    :team,
    :trackingToken
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      answer: {Gleanex.Admin.Answer, :t},
      app: {Gleanex.Admin.AppResult, :t},
      chat: {Gleanex.Admin.ChatMetadata, :t},
      code: {Gleanex.Admin.Code, :t},
      collection: {Gleanex.Admin.Collection, :t},
      customEntity: {Gleanex.Admin.CustomEntity, :t},
      customer: {Gleanex.Admin.Customer, :t},
      disambiguation: {Gleanex.Admin.Disambiguation, :t},
      document: {Gleanex.Admin.Document, :t},
      extractedQnA: {Gleanex.Admin.ExtractedQnA, :t},
      generatedQna: {Gleanex.Admin.GeneratedQna, :t},
      meeting: {Gleanex.Admin.Meeting, :t},
      person: {Gleanex.Admin.Person, :t},
      prominence: {:enum, ["HERO", "PROMOTED", "STANDARD"]},
      querySuggestions: {Gleanex.Admin.QuerySuggestionList, :t},
      relatedDocuments: [{Gleanex.Admin.RelatedDocuments, :t}],
      relatedQuestion: {Gleanex.Admin.RelatedQuestion, :t},
      shortcut: {Gleanex.Admin.Shortcut, :t},
      snippets: [{Gleanex.Admin.SearchResultSnippet, :t}],
      source: {:enum, ["EXPERT_DETECTION", "ENTITY_NLQ", "CALENDAR_EVENT", "AGENT"]},
      team: {Gleanex.Admin.Team, :t},
      trackingToken: :string
    ]
  end
end
