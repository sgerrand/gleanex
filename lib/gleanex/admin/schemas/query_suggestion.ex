defmodule Gleanex.Admin.QuerySuggestion do
  @moduledoc """
  Provides struct and type for a QuerySuggestion
  """

  @type t :: %__MODULE__{
          datasource: String.t() | nil,
          inputDetails: Gleanex.Admin.SearchRequestInputDetails.t() | nil,
          label: String.t() | nil,
          missingTerm: String.t() | nil,
          query: String.t(),
          ranges: [Gleanex.Admin.TextRange.t()] | nil,
          requestOptions: Gleanex.Admin.SearchRequestOptions.t() | nil,
          resultTab: Gleanex.Admin.ResultTab.t() | nil,
          searchProviderInfo: Gleanex.Admin.SearchProviderInfo.t() | nil
        }

  defstruct [
    :datasource,
    :inputDetails,
    :label,
    :missingTerm,
    :query,
    :ranges,
    :requestOptions,
    :resultTab,
    :searchProviderInfo
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      datasource: :string,
      inputDetails: {Gleanex.Admin.SearchRequestInputDetails, :t},
      label: :string,
      missingTerm: :string,
      query: :string,
      ranges: [{Gleanex.Admin.TextRange, :t}],
      requestOptions: {Gleanex.Admin.SearchRequestOptions, :t},
      resultTab: {Gleanex.Admin.ResultTab, :t},
      searchProviderInfo: {Gleanex.Admin.SearchProviderInfo, :t}
    ]
  end
end
