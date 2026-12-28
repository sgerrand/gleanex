defmodule Gleanex.Platform.UsageIdpGroupPool do
  @moduledoc """
  Provides struct and type for a UsageIdpGroupPool
  """

  @type t :: %__MODULE__{
          dedicated_rank: integer | nil,
          idp_group_id: String.t(),
          mode: String.t()
        }

  defstruct [:dedicated_rank, :idp_group_id, :mode]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      dedicated_rank: :integer,
      idp_group_id: :string,
      mode: {:enum, ["VISIBILITY_ONLY", "STANDARD", "DEDICATED"]}
    ]
  end
end
