defmodule Gleanex.Platform.Models do
  @moduledoc """
  Provides API endpoint related to models
  """

  @default_client Gleanex.HTTP

  @doc """
  List models

  Lists the models that the deployment configures for the caller. `endpoints` reports which Platform endpoints accept each model. For a caller that passes the access check, a model without `endpoints.chat` is rejected at `/model`. Other request checks still apply.

  ## Options

    * `page_size`: Maximum number of models to return. Defaults to 20. Maximum is 100.
    * `cursor`: Opaque pagination cursor from a previous response. Cursors do not expire.
      

  """
  @spec list(opts :: keyword) ::
          {:ok, Gleanex.Platform.ModelsListResponse.t()} | {:error, Gleanex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:cursor, :page_size])

    client.request(%{
      args: [],
      call: {Gleanex.Platform.Models, :list},
      url: "/models",
      method: :get,
      query: query,
      response: [
        {200, {Gleanex.Platform.ModelsListResponse, :t}},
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
