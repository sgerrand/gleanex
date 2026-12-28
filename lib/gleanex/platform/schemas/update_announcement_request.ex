defmodule Gleanex.Platform.UpdateAnnouncementRequest do
  @moduledoc """
  Provides struct and type for a UpdateAnnouncementRequest
  """

  @type t :: %__MODULE__{
          body: String.t() | nil,
          emoji: String.t() | nil,
          end_at: DateTime.t() | nil,
          start_at: DateTime.t() | nil,
          title: String.t() | nil
        }

  defstruct [:body, :emoji, :end_at, :start_at, :title]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      body: :string,
      emoji: :string,
      end_at: {:string, "date-time"},
      start_at: {:string, "date-time"},
      title: :string
    ]
  end
end
