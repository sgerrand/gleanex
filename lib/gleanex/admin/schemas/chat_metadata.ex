defmodule Gleanex.Admin.ChatMetadata do
  @moduledoc """
  Provides struct and type for a ChatMetadata
  """

  @type t :: %__MODULE__{
          applicationId: String.t() | nil,
          applicationName: String.t() | nil,
          createTime: integer | nil,
          createdBy: Gleanex.Admin.Person.t() | nil,
          icon: Gleanex.Admin.IconConfig.t() | nil,
          id: String.t() | nil,
          name: String.t() | nil,
          roles: [Gleanex.Admin.UserRoleSpecification.t()] | nil,
          status: String.t() | nil,
          updateTime: integer | nil
        }

  defstruct [
    :applicationId,
    :applicationName,
    :createTime,
    :createdBy,
    :icon,
    :id,
    :name,
    :roles,
    :status,
    :updateTime
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      applicationId: :string,
      applicationName: :string,
      createTime: :integer,
      createdBy: {Gleanex.Admin.Person, :t},
      icon: {Gleanex.Admin.IconConfig, :t},
      id: :string,
      name: :string,
      roles: [{Gleanex.Admin.UserRoleSpecification, :t}],
      status: {:enum, ["SUCCESS", "ERROR", "IN_PROGRESS", "CANCELLED"]},
      updateTime: :integer
    ]
  end
end
