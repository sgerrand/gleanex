defmodule Gleanex.Platform.Model do
  @moduledoc """
  Provides struct and type for a Model
  """

  @type t :: %__MODULE__{
          creator: String.t(),
          description: String.t() | nil,
          display_name: String.t(),
          endpoints: Gleanex.Platform.ModelEndpoints.t(),
          id: String.t()
        }

  defstruct [:creator, :description, :display_name, :endpoints, :id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      creator: :string,
      description: :string,
      display_name: :string,
      endpoints: {Gleanex.Platform.ModelEndpoints, :t},
      id: :string
    ]
  end
end
