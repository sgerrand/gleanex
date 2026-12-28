defmodule Gleanex.Admin.Team do
  @moduledoc """
  Provides struct and type for a Team
  """

  @type t :: %__MODULE__{
          bannerUrl: String.t() | nil,
          businessUnit: String.t() | nil,
          canBeDeleted: boolean | nil,
          createdFrom: String.t() | nil,
          customFields: [Gleanex.Admin.CustomFieldData.t()] | nil,
          datasource: String.t() | nil,
          datasourceProfiles: [Gleanex.Admin.DatasourceProfile.t()] | nil,
          department: String.t() | nil,
          description: String.t() | nil,
          emails: [Gleanex.Admin.TeamEmail.t()] | nil,
          externalLink: String.t() | nil,
          id: String.t() | nil,
          lastUpdatedAt: DateTime.t() | nil,
          loggingId: String.t() | nil,
          memberCount: integer | nil,
          members: [Gleanex.Admin.PersonToTeamRelationship.t()] | nil,
          name: String.t() | nil,
          permissions: Gleanex.Admin.ObjectPermissions.t() | nil,
          photoUrl: String.t() | nil,
          relatedObjects: map | nil,
          status: String.t() | nil
        }

  defstruct [
    :bannerUrl,
    :businessUnit,
    :canBeDeleted,
    :createdFrom,
    :customFields,
    :datasource,
    :datasourceProfiles,
    :department,
    :description,
    :emails,
    :externalLink,
    :id,
    :lastUpdatedAt,
    :loggingId,
    :memberCount,
    :members,
    :name,
    :permissions,
    :photoUrl,
    :relatedObjects,
    :status
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      bannerUrl: {:string, "url"},
      businessUnit: :string,
      canBeDeleted: :boolean,
      createdFrom: :string,
      customFields: [{Gleanex.Admin.CustomFieldData, :t}],
      datasource: :string,
      datasourceProfiles: [{Gleanex.Admin.DatasourceProfile, :t}],
      department: :string,
      description: :string,
      emails: [{Gleanex.Admin.TeamEmail, :t}],
      externalLink: {:string, "uri"},
      id: :string,
      lastUpdatedAt: {:string, "date-time"},
      loggingId: :string,
      memberCount: :integer,
      members: [{Gleanex.Admin.PersonToTeamRelationship, :t}],
      name: :string,
      permissions: {Gleanex.Admin.ObjectPermissions, :t},
      photoUrl: {:string, "url"},
      relatedObjects: :map,
      status: {:enum, ["PROCESSED", "QUEUED_FOR_CREATION", "QUEUED_FOR_DELETION"]}
    ]
  end
end
