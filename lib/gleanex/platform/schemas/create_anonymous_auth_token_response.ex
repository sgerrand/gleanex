defmodule Gleanex.Platform.CreateAnonymousAuthTokenResponse do
  @moduledoc """
  Provides struct and type for a CreateAnonymousAuthTokenResponse
  """

  @type t :: %__MODULE__{
          anonymous_auth_token: Gleanex.Platform.AnonymousAuthToken.t(),
          request_id: String.t()
        }

  defstruct [:anonymous_auth_token, :request_id]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [anonymous_auth_token: {Gleanex.Platform.AnonymousAuthToken, :t}, request_id: :string]
  end
end
