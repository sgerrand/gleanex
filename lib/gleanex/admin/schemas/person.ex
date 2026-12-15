defmodule Gleanex.Admin.Person do
  @moduledoc """
  Provides struct and type for a Person
  """

  @type t :: %__MODULE__{
          identityOnly: boolean | nil,
          metadata: Gleanex.Admin.PersonMetadata.t() | nil,
          name: String.t(),
          obfuscatedId: String.t(),
          relatedDocuments: [Gleanex.Admin.RelatedDocuments.t()] | nil
        }

  defstruct [:identityOnly, :metadata, :name, :obfuscatedId, :relatedDocuments]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      identityOnly: :boolean,
      metadata: {Gleanex.Admin.PersonMetadata, :t},
      name: :string,
      obfuscatedId: :string,
      relatedDocuments: [{Gleanex.Admin.RelatedDocuments, :t}]
    ]
  end
end
