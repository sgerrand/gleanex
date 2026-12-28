defmodule Gleanex.Platform.Announcement do
  @moduledoc """
  Provides struct and type for a Announcement
  """

  @type t :: %__MODULE__{
          announcement_id: String.t() | nil,
          author: Gleanex.Platform.PersonReference.t() | nil,
          body: String.t() | nil,
          created_at: DateTime.t() | nil,
          emoji: String.t() | nil,
          end_at: DateTime.t() | nil,
          start_at: DateTime.t() | nil,
          title: String.t() | nil,
          updated_at: DateTime.t() | nil
        }

  defstruct [
    :announcement_id,
    :author,
    :body,
    :created_at,
    :emoji,
    :end_at,
    :start_at,
    :title,
    :updated_at
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      announcement_id: :string,
      author: {Gleanex.Platform.PersonReference, :t},
      body: :string,
      created_at: {:string, "date-time"},
      emoji: :string,
      end_at: {:string, "date-time"},
      start_at: {:string, "date-time"},
      title: :string,
      updated_at: {:string, "date-time"}
    ]
  end
end
