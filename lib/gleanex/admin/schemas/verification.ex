defmodule Gleanex.Admin.Verification do
  @moduledoc """
  Provides struct and type for a Verification
  """

  @type t :: %__MODULE__{
          metadata: Gleanex.Admin.VerificationMetadata.t() | nil,
          state: String.t()
        }

  defstruct [:metadata, :state]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      metadata: {Gleanex.Admin.VerificationMetadata, :t},
      state: {:enum, ["UNVERIFIED", "VERIFIED", "DEPRECATED"]}
    ]
  end
end
