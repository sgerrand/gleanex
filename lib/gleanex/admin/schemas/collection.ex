defmodule Gleanex.Admin.Collection do
  @moduledoc """
  Provides struct and type for a Collection
  """

  @type t :: %__MODULE__{
          childCount: integer | nil,
          children: [Gleanex.Admin.Collection.t()] | nil,
          createTime: DateTime.t() | nil,
          creator: Gleanex.Admin.Person.t() | nil,
          favoriteInfo: Gleanex.Admin.FavoriteInfo.t() | nil,
          id: integer | nil,
          itemCount: integer | nil,
          items: [Gleanex.Admin.CollectionItem.t()] | nil,
          permissions: Gleanex.Admin.ObjectPermissions.t() | nil,
          pinMetadata: Gleanex.Admin.CollectionPinnedMetadata.t() | nil,
          roles: [Gleanex.Admin.UserRoleSpecification.t()] | nil,
          shortcuts: [String.t()] | nil,
          trackingToken: String.t() | nil,
          updateTime: DateTime.t() | nil,
          updatedBy: Gleanex.Admin.Person.t() | nil
        }

  defstruct [
    :childCount,
    :children,
    :createTime,
    :creator,
    :favoriteInfo,
    :id,
    :itemCount,
    :items,
    :permissions,
    :pinMetadata,
    :roles,
    :shortcuts,
    :trackingToken,
    :updateTime,
    :updatedBy
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      childCount: :integer,
      children: [{Gleanex.Admin.Collection, :t}],
      createTime: {:string, "date-time"},
      creator: {Gleanex.Admin.Person, :t},
      favoriteInfo: {Gleanex.Admin.FavoriteInfo, :t},
      id: :integer,
      itemCount: :integer,
      items: [{Gleanex.Admin.CollectionItem, :t}],
      permissions: {Gleanex.Admin.ObjectPermissions, :t},
      pinMetadata: {Gleanex.Admin.CollectionPinnedMetadata, :t},
      roles: [{Gleanex.Admin.UserRoleSpecification, :t}],
      shortcuts: [:string],
      trackingToken: :string,
      updateTime: {:string, "date-time"},
      updatedBy: {Gleanex.Admin.Person, :t}
    ]
  end
end
