defmodule Gleanex.Admin.UserRoleSpecification do
  @moduledoc """
  Provides struct and type for a UserRoleSpecification
  """

  @type t :: %__MODULE__{
          group: Gleanex.Admin.Group.t() | nil,
          person: Gleanex.Admin.Person.t() | nil,
          role: String.t(),
          sourceDocumentSpec: map | nil
        }

  defstruct [:group, :person, :role, :sourceDocumentSpec]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      group: {Gleanex.Admin.Group, :t},
      person: {Gleanex.Admin.Person, :t},
      role: {:enum, ["OWNER", "VIEWER", "ANSWER_MODERATOR", "EDITOR", "VERIFIER"]},
      sourceDocumentSpec: :map
    ]
  end
end
