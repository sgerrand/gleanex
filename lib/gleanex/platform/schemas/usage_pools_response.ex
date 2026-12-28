defmodule Gleanex.Platform.UsagePoolsResponse do
  @moduledoc """
  Provides struct and type for a UsagePoolsResponse
  """

  @type t :: %__MODULE__{
          request_id: String.t(),
          usage_pools: Gleanex.Platform.UsagePoolsResource.t()
        }

  defstruct [:request_id, :usage_pools]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [request_id: :string, usage_pools: {Gleanex.Platform.UsagePoolsResource, :t}]
  end
end
