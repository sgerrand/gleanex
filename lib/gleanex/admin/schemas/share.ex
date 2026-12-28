defmodule Gleanex.Admin.Share do
  @moduledoc """
  Provides struct and type for a Share
  """

  @type t :: %__MODULE__{
          numDaysAgo: integer,
          sharer: Gleanex.Admin.Person.t() | nil,
          sharingDocument: Gleanex.Admin.Document.t() | nil
        }

  defstruct [:numDaysAgo, :sharer, :sharingDocument]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      numDaysAgo: :integer,
      sharer: {Gleanex.Admin.Person, :t},
      sharingDocument: {Gleanex.Admin.Document, :t}
    ]
  end
end
