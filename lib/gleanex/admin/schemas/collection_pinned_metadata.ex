defmodule Gleanex.Admin.CollectionPinnedMetadata do
  @moduledoc """
  Provides struct and type for a CollectionPinnedMetadata
  """

  @type t :: %__MODULE__{
          eligiblePins: [Gleanex.Admin.CollectionPinMetadata.t()] | nil,
          existingPins: [Gleanex.Admin.CollectionPinTarget.t()] | nil
        }

  defstruct [:eligiblePins, :existingPins]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      eligiblePins: [{Gleanex.Admin.CollectionPinMetadata, :t}],
      existingPins: [{Gleanex.Admin.CollectionPinTarget, :t}]
    ]
  end
end
