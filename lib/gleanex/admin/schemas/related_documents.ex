defmodule Gleanex.Admin.RelatedDocuments do
  @moduledoc """
  Provides struct and type for a RelatedDocuments
  """

  @type t :: %__MODULE__{
          associatedEntityId: String.t() | nil,
          documents: [Gleanex.Admin.Document.t()] | nil,
          querySuggestion: Gleanex.Admin.QuerySuggestion.t() | nil,
          relation: String.t() | nil,
          results: [Gleanex.Admin.SearchResult.t()] | nil
        }

  defstruct [:associatedEntityId, :documents, :querySuggestion, :relation, :results]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      associatedEntityId: :string,
      documents: [{Gleanex.Admin.Document, :t}],
      querySuggestion: {Gleanex.Admin.QuerySuggestion, :t},
      relation:
        {:enum,
         [
           "ATTACHMENT",
           "CANONICAL",
           "CASE",
           "contact",
           "CONTACT",
           "CONVERSATION_MESSAGES",
           "EXPERT",
           "FROM",
           "HIGHLIGHT",
           "opportunity",
           "OPPORTUNITY",
           "RECENT",
           "SOURCE",
           "TICKET",
           "TRANSCRIPT",
           "WITH"
         ]},
      results: [{Gleanex.Admin.SearchResult, :t}]
    ]
  end
end
