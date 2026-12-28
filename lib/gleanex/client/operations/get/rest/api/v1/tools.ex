defmodule Gleanex.Client.Get.Rest.Api.V1.Tools do
  @moduledoc """
  Provides API endpoint related to get/rest/api/v1/tools
  """

  @default_client Gleanex.HTTP

  @doc """
  List available tools

  Returns a filtered set of available tools based on optional tool name parameters. If no filters are provided, all available tools are returned.

  ## Options

    * `toolNames`: Optional array of tool names to filter by

  """
  @spec list(opts :: keyword) ::
          {:ok, Gleanex.Client.ToolsListResponse.t()} | {:error, Gleanex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:toolNames])

    client.request(%{
      args: [],
      call: {Gleanex.Client.Get.Rest.Api.V1.Tools, :list},
      url: "/tools/list",
      method: :get,
      query: query,
      response: [
        {200, {Gleanex.Client.ToolsListResponse, :t}},
        {400, :null},
        {401, :null},
        {404, :null},
        {429, :null}
      ],
      opts: opts
    })
  end
end
