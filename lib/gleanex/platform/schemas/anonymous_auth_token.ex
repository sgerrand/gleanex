defmodule Gleanex.Platform.AnonymousAuthToken do
  @moduledoc """
  Provides struct and type for a AnonymousAuthToken
  """

  @type t :: %__MODULE__{expires_at: DateTime.t(), token: String.t()}

  defstruct [:expires_at, :token]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [expires_at: {:string, "date-time"}, token: :string]
  end
end
