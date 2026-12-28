defmodule Gleanex.Admin.CalendarAttendee do
  @moduledoc """
  Provides struct and type for a CalendarAttendee
  """

  @type t :: %__MODULE__{
          groupAttendees: [Gleanex.Admin.CalendarAttendee.t()] | nil,
          isInGroup: boolean | nil,
          isOrganizer: boolean | nil,
          person: Gleanex.Admin.Person.t(),
          responseStatus: String.t() | nil
        }

  defstruct [:groupAttendees, :isInGroup, :isOrganizer, :person, :responseStatus]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      groupAttendees: [{Gleanex.Admin.CalendarAttendee, :t}],
      isInGroup: :boolean,
      isOrganizer: :boolean,
      person: {Gleanex.Admin.Person, :t},
      responseStatus: {:enum, ["ACCEPTED", "DECLINED", "NO_RESPONSE", "TENTATIVE"]}
    ]
  end
end
