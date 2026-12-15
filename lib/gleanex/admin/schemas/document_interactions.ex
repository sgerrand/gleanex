defmodule Gleanex.Admin.DocumentInteractions do
  @moduledoc """
  Provides struct and type for a DocumentInteractions
  """

  @type t :: %__MODULE__{
          numComments: integer | nil,
          numReactions: integer | nil,
          reactions: [String.t()] | nil,
          reacts: [Gleanex.Admin.Reaction.t()] | nil,
          shares: [Gleanex.Admin.Share.t()] | nil,
          visitorCount: Gleanex.Admin.CountInfo.t() | nil
        }

  defstruct [:numComments, :numReactions, :reactions, :reacts, :shares, :visitorCount]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      numComments: :integer,
      numReactions: :integer,
      reactions: [:string],
      reacts: [{Gleanex.Admin.Reaction, :t}],
      shares: [{Gleanex.Admin.Share, :t}],
      visitorCount: {Gleanex.Admin.CountInfo, :t}
    ]
  end
end
