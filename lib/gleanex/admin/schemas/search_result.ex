defmodule Gleanex.Admin.SearchResult do
  @moduledoc """
  Provides struct and type for a SearchResult
  """

  @type t :: %__MODULE__{
          allClusteredResults: [Gleanex.Admin.ClusterGroup.t()] | nil,
          attachmentContext: String.t() | nil,
          attachmentCount: integer | nil,
          attachments: [Gleanex.Admin.SearchResult.t()] | nil,
          backlinkResults: [Gleanex.Admin.SearchResult.t()] | nil,
          clusterType: String.t() | nil,
          clusteredResults: [Gleanex.Admin.SearchResult.t()] | nil,
          document: Gleanex.Admin.Document.t() | nil,
          fullText: String.t() | nil,
          fullTextList: [String.t()] | nil,
          mustIncludeSuggestions: Gleanex.Admin.QuerySuggestionList.t() | nil,
          nativeAppUrl: String.t() | nil,
          pins: [Gleanex.Admin.PinDocument.t()] | nil,
          prominence: String.t() | nil,
          querySuggestion: Gleanex.Admin.QuerySuggestion.t() | nil,
          relatedResults: [Gleanex.Admin.RelatedDocuments.t()] | nil,
          snippets: [Gleanex.Admin.SearchResultSnippet.t()] | nil,
          structuredResults: [Gleanex.Admin.StructuredResult.t()] | nil,
          title: String.t() | nil,
          trackingToken: String.t() | nil,
          url: String.t()
        }

  defstruct [
    :allClusteredResults,
    :attachmentContext,
    :attachmentCount,
    :attachments,
    :backlinkResults,
    :clusterType,
    :clusteredResults,
    :document,
    :fullText,
    :fullTextList,
    :mustIncludeSuggestions,
    :nativeAppUrl,
    :pins,
    :prominence,
    :querySuggestion,
    :relatedResults,
    :snippets,
    :structuredResults,
    :title,
    :trackingToken,
    :url
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      allClusteredResults: [{Gleanex.Admin.ClusterGroup, :t}],
      attachmentContext: :string,
      attachmentCount: :integer,
      attachments: [{Gleanex.Admin.SearchResult, :t}],
      backlinkResults: [{Gleanex.Admin.SearchResult, :t}],
      clusterType:
        {:enum,
         [
           "SIMILAR",
           "FRESHNESS",
           "TITLE",
           "CONTENT",
           "NONE",
           "THREAD_REPLY",
           "THREAD_ROOT",
           "PREFIX",
           "SUFFIX",
           "AUTHOR_PREFIX",
           "AUTHOR_SUFFIX"
         ]},
      clusteredResults: [{Gleanex.Admin.SearchResult, :t}],
      document: {Gleanex.Admin.Document, :t},
      fullText: :string,
      fullTextList: [:string],
      mustIncludeSuggestions: {Gleanex.Admin.QuerySuggestionList, :t},
      nativeAppUrl: :string,
      pins: [{Gleanex.Admin.PinDocument, :t}],
      prominence: {:enum, ["HERO", "PROMOTED", "STANDARD"]},
      querySuggestion: {Gleanex.Admin.QuerySuggestion, :t},
      relatedResults: [{Gleanex.Admin.RelatedDocuments, :t}],
      snippets: [{Gleanex.Admin.SearchResultSnippet, :t}],
      structuredResults: [{Gleanex.Admin.StructuredResult, :t}],
      title: :string,
      trackingToken: :string,
      url: :string
    ]
  end
end
