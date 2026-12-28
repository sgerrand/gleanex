defmodule Gleanex.Platform.AnnouncementResponse do
  @moduledoc """
  Provides struct and type for a AnnouncementResponse
  """

  @type t :: %__MODULE__{announcement: Gleanex.Platform.Announcement.t(), request_id: String.t()}

  defstruct [:announcement, :request_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [announcement: {Gleanex.Platform.Announcement, :t}, request_id: :string]
  end
end
