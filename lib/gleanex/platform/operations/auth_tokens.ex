defmodule Gleanex.Platform.AuthTokens do
  @moduledoc """
  Provides API endpoint related to auth tokens
  """

  @default_client Gleanex.HTTP

  @doc """
  Create an anonymous auth token

  Creates a short-lived auth token for anonymous external search, for example with the [Web SDK](https://developers.glean.com/web). Call this from your backend with an API token that has anonymous permissions and the anonymous_auth_tokens:write scope, then pass the returned token to the browser. The returned token acts as no user and expires at expires_at. Any other caller gets 403, and so does a deployment where anonymous external search is off.

  """
  @spec anonymous_auth_tokens_create(opts :: keyword) ::
          {:ok, Gleanex.Platform.CreateAnonymousAuthTokenResponse.t()}
          | {:error, Gleanex.Error.t()}
  def anonymous_auth_tokens_create(opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [],
      call: {Gleanex.Platform.AuthTokens, :anonymous_auth_tokens_create},
      url: "/anonymous-auth-tokens",
      method: :post,
      response: [
        {201, {Gleanex.Platform.CreateAnonymousAuthTokenResponse, :t}},
        {400, {Gleanex.Platform.ProblemDetail, :t}},
        {401, {Gleanex.Platform.ProblemDetail, :t}},
        {403, {Gleanex.Platform.ProblemDetail, :t}},
        {404, {Gleanex.Platform.ProblemDetail, :t}},
        {408, {Gleanex.Platform.ProblemDetail, :t}},
        {429, {Gleanex.Platform.ProblemDetail, :t}},
        {500, {Gleanex.Platform.ProblemDetail, :t}},
        {503, {Gleanex.Platform.ProblemDetail, :t}}
      ],
      opts: opts
    })
  end
end
