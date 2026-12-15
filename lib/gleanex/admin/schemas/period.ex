defmodule Gleanex.Admin.Period do
  @moduledoc """
  Provides struct and type for a Period
  """

  @type t :: %__MODULE__{
          end: Gleanex.Admin.TimePoint.t() | nil,
          maxDaysFromNow: integer | nil,
          minDaysFromNow: integer | nil,
          start: Gleanex.Admin.TimePoint.t() | nil
        }

  defstruct [:end, :maxDaysFromNow, :minDaysFromNow, :start]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      end: {Gleanex.Admin.TimePoint, :t},
      maxDaysFromNow: :integer,
      minDaysFromNow: :integer,
      start: {Gleanex.Admin.TimePoint, :t}
    ]
  end
end
