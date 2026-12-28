defmodule Gleanex.Admin.StructuredTextItem do
  @moduledoc """
  Provides struct and type for a StructuredTextItem
  """

  @type t :: %__MODULE__{
          document: Gleanex.Admin.Document.t() | nil,
          link: String.t() | nil,
          structuredResult: Gleanex.Admin.StructuredResult.t() | nil,
          text: String.t() | nil
        }

  defstruct [:document, :link, :structuredResult, :text]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      document: {Gleanex.Admin.Document, :t},
      link: :string,
      structuredResult: {Gleanex.Admin.StructuredResult, :t},
      text: :string
    ]
  end
end
