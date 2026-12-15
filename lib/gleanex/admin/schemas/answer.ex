defmodule Gleanex.Admin.Answer do
  @moduledoc """
  Provides struct and type for a Answer
  """

  @type t :: %__MODULE__{
          addedRoles: [Gleanex.Admin.UserRoleSpecification.t()] | nil,
          audienceFilters: [Gleanex.Admin.FacetFilter.t()] | nil,
          author: Gleanex.Admin.Person.t() | nil,
          boardId: integer | nil,
          bodyText: String.t() | nil,
          collections: [Gleanex.Admin.Collection.t()] | nil,
          combinedAnswerText: Gleanex.Admin.StructuredText.t() | nil,
          createTime: DateTime.t() | nil,
          docId: String.t() | nil,
          documentCategory: String.t() | nil,
          id: integer | nil,
          likes: Gleanex.Admin.AnswerLikes.t() | nil,
          permissions: Gleanex.Admin.ObjectPermissions.t() | nil,
          question: String.t() | nil,
          questionVariations: [String.t()] | nil,
          removedRoles: [Gleanex.Admin.UserRoleSpecification.t()] | nil,
          roles: [Gleanex.Admin.UserRoleSpecification.t()] | nil,
          sourceDocument: Gleanex.Admin.Document.t() | nil,
          sourceDocumentSpec: map | nil,
          sourceType: String.t() | nil,
          trackingToken: String.t() | nil,
          updateTime: DateTime.t() | nil,
          updatedBy: Gleanex.Admin.Person.t() | nil,
          verification: Gleanex.Admin.Verification.t() | nil
        }

  defstruct [
    :addedRoles,
    :audienceFilters,
    :author,
    :boardId,
    :bodyText,
    :collections,
    :combinedAnswerText,
    :createTime,
    :docId,
    :documentCategory,
    :id,
    :likes,
    :permissions,
    :question,
    :questionVariations,
    :removedRoles,
    :roles,
    :sourceDocument,
    :sourceDocumentSpec,
    :sourceType,
    :trackingToken,
    :updateTime,
    :updatedBy,
    :verification
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      addedRoles: [{Gleanex.Admin.UserRoleSpecification, :t}],
      audienceFilters: [{Gleanex.Admin.FacetFilter, :t}],
      author: {Gleanex.Admin.Person, :t},
      boardId: :integer,
      bodyText: :string,
      collections: [{Gleanex.Admin.Collection, :t}],
      combinedAnswerText: {Gleanex.Admin.StructuredText, :t},
      createTime: {:string, "date-time"},
      docId: :string,
      documentCategory: :string,
      id: :integer,
      likes: {Gleanex.Admin.AnswerLikes, :t},
      permissions: {Gleanex.Admin.ObjectPermissions, :t},
      question: :string,
      questionVariations: [:string],
      removedRoles: [{Gleanex.Admin.UserRoleSpecification, :t}],
      roles: [{Gleanex.Admin.UserRoleSpecification, :t}],
      sourceDocument: {Gleanex.Admin.Document, :t},
      sourceDocumentSpec: :map,
      sourceType: {:enum, ["DOCUMENT", "ASSISTANT"]},
      trackingToken: :string,
      updateTime: {:string, "date-time"},
      updatedBy: {Gleanex.Admin.Person, :t},
      verification: {Gleanex.Admin.Verification, :t}
    ]
  end
end
