defmodule Gleanex.Platform.Announcements do
  @moduledoc """
  Provides API endpoints related to announcements
  """

  @default_client Gleanex.HTTP

  @doc """
  Create an announcement

  Create and publish an announcement that every user can see between start_at and end_at. The caller needs permission to create announcements, otherwise the request returns 403 insufficient_permissions. When start_at is omitted, the announcement starts when the request is processed. end_at must be after start_at.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec create(body :: Gleanex.Platform.CreateAnnouncementRequest.t(), opts :: keyword) ::
          {:ok, Gleanex.Platform.AnnouncementResponse.t()} | {:error, Gleanex.Error.t()}
  def create(body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [body: body],
      call: {Gleanex.Platform.Announcements, :create},
      url: "/announcements",
      body: body,
      method: :post,
      request: [{"application/json", {Gleanex.Platform.CreateAnnouncementRequest, :t}}],
      response: [
        {201, {Gleanex.Platform.AnnouncementResponse, :t}},
        {400, {Gleanex.Platform.ProblemDetail, :t}},
        {401, {Gleanex.Platform.ProblemDetail, :t}},
        {403, {Gleanex.Platform.ProblemDetail, :t}},
        {404, {Gleanex.Platform.ProblemDetail, :t}},
        {408, {Gleanex.Platform.ProblemDetail, :t}},
        {413, {Gleanex.Platform.ProblemDetail, :t}},
        {429, {Gleanex.Platform.ProblemDetail, :t}},
        {500, {Gleanex.Platform.ProblemDetail, :t}},
        {503, {Gleanex.Platform.ProblemDetail, :t}}
      ],
      opts: opts
    })
  end

  @doc """
  Delete an announcement

  Delete an announcement and its draft. The caller needs permission to delete announcements, or must have created the announcement; otherwise the request returns 403 insufficient_permissions. An announcement that the caller cannot see returns 404 resource_not_found.

  """
  @spec delete(announcement_id :: String.t(), opts :: keyword) ::
          :ok | {:error, Gleanex.Error.t()}
  def delete(announcement_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [announcement_id: announcement_id],
      call: {Gleanex.Platform.Announcements, :delete},
      url: "/announcements/#{announcement_id}",
      method: :delete,
      response: [
        {204, :null},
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

  @doc """
  Get an announcement

  Get one published announcement by its announcement_id. An announcement_id that is not valid, that no announcement uses, or whose announcement the caller cannot see returns 404 resource_not_found, so a caller cannot tell these cases apart. A draft, an unpublished announcement, and a Social Feed post also return 404.

  """
  @spec get(announcement_id :: String.t(), opts :: keyword) ::
          {:ok, Gleanex.Platform.AnnouncementResponse.t()} | {:error, Gleanex.Error.t()}
  def get(announcement_id, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [announcement_id: announcement_id],
      call: {Gleanex.Platform.Announcements, :get},
      url: "/announcements/#{announcement_id}",
      method: :get,
      response: [
        {200, {Gleanex.Platform.AnnouncementResponse, :t}},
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

  @doc """
  List announcements

  List the published announcements that the caller can see, ordered by updated_at with the most recently updated first, then by announcement_id. A caller who can create announcements sees every published announcement, including one that is scheduled for the future. Any other caller sees a published announcement that the caller created, and a published announcement that has started and whose audience includes the caller. Drafts and unpublished announcements are never returned. This API returns regular announcements only, not Social Feed posts.

  ## Options

    * `page_size`: Maximum number of announcements to return. Defaults to 50. Maximum is 100.
    * `cursor`: Opaque pagination cursor from a previous response.

  """
  @spec list(opts :: keyword) ::
          {:ok, Gleanex.Platform.ListAnnouncementsResponse.t()} | {:error, Gleanex.Error.t()}
  def list(opts \\ []) do
    client = opts[:client] || @default_client
    query = Keyword.take(opts, [:cursor, :page_size])

    client.request(%{
      args: [],
      call: {Gleanex.Platform.Announcements, :list},
      url: "/announcements",
      method: :get,
      query: query,
      response: [
        {200, {Gleanex.Platform.ListAnnouncementsResponse, :t}},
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

  @doc """
  Update an announcement

  Update the properties that the request sends and keep the others, including the audience. An empty string for body or emoji clears it. The caller needs permission to update announcements, or must have created the announcement; otherwise the request returns 403 insufficient_permissions. An announcement that the caller cannot see returns 404 resource_not_found. end_at must be after start_at. The token needs both announcements:read and announcements:write, because the response returns the whole announcement, including the properties that the request does not send.

  ## Request Body

  **Content Types**: `application/json`
  """
  @spec update(
          announcement_id :: String.t(),
          body :: Gleanex.Platform.UpdateAnnouncementRequest.t(),
          opts :: keyword
        ) :: {:ok, Gleanex.Platform.AnnouncementResponse.t()} | {:error, Gleanex.Error.t()}
  def update(announcement_id, body, opts \\ []) do
    client = opts[:client] || @default_client

    client.request(%{
      args: [announcement_id: announcement_id, body: body],
      call: {Gleanex.Platform.Announcements, :update},
      url: "/announcements/#{announcement_id}",
      body: body,
      method: :patch,
      request: [{"application/json", {Gleanex.Platform.UpdateAnnouncementRequest, :t}}],
      response: [
        {200, {Gleanex.Platform.AnnouncementResponse, :t}},
        {400, {Gleanex.Platform.ProblemDetail, :t}},
        {401, {Gleanex.Platform.ProblemDetail, :t}},
        {403, {Gleanex.Platform.ProblemDetail, :t}},
        {404, {Gleanex.Platform.ProblemDetail, :t}},
        {408, {Gleanex.Platform.ProblemDetail, :t}},
        {413, {Gleanex.Platform.ProblemDetail, :t}},
        {429, {Gleanex.Platform.ProblemDetail, :t}},
        {500, {Gleanex.Platform.ProblemDetail, :t}},
        {503, {Gleanex.Platform.ProblemDetail, :t}}
      ],
      opts: opts
    })
  end
end
