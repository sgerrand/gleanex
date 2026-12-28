defmodule Gleanex.Platform.AgentsSearchRequest do
  @moduledoc """
  Provides struct and type for a AgentsSearchRequest
  """

  @type t :: %__MODULE__{
          cursor: String.t() | nil,
          name: String.t() | nil,
          page_size: integer | nil
        }

  defstruct [:cursor, :name, :page_size]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [cursor: :string, name: :string, page_size: :integer]
  end
end
