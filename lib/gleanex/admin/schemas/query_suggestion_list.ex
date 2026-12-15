defmodule Gleanex.Admin.QuerySuggestionList do
  @moduledoc """
  Provides struct and type for a QuerySuggestionList
  """

  @type t :: %__MODULE__{
          person: Gleanex.Admin.Person.t() | nil,
          suggestions: [Gleanex.Admin.QuerySuggestion.t()] | nil
        }

  defstruct [:person, :suggestions]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [person: {Gleanex.Admin.Person, :t}, suggestions: [{Gleanex.Admin.QuerySuggestion, :t}]]
  end
end
