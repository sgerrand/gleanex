defmodule Gleanex.Client.Post.Rest.Api.V1.Tools do
  @moduledoc """
  Provides API endpoint related to post/rest/api/v1/tools
  """

  @default_client Gleanex.HTTP

  @doc """
  Execute the specified tool

  Execute the specified tool with provided parameters

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec call(body :: Gleanex.Client.ToolsCallRequest.t(), opts :: keyword) ::
          {:ok, Gleanex.Client.ToolsCallResponse.t()} | {:error, Gleanex.Error.t()}
  def call(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Gleanex.Client.Post.Rest.Api.V1.Tools, :call},
      url: "/tools/call",
      body: body,
      method: :post,
      request: [{"application/json", {Gleanex.Client.ToolsCallRequest, :t}}],
      response: [
        {200, {Gleanex.Client.ToolsCallResponse, :t}},
        {400, :null},
        {401, :null},
        {404, :null},
        {429, :null}
      ],
      opts: opts
    })
  end
end
