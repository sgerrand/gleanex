defmodule Gleanex.Admin.VerificationMetadata do
  @moduledoc """
  Provides struct and type for a VerificationMetadata
  """

  @type t :: %__MODULE__{
          candidateVerifiers: [Gleanex.Admin.Person.t()] | nil,
          document: Gleanex.Admin.Document.t() | nil,
          expirationTs: integer | nil,
          lastReminder: Gleanex.Admin.Reminder.t() | nil,
          lastVerificationTs: integer | nil,
          lastVerifier: Gleanex.Admin.Person.t() | nil,
          reminders: [Gleanex.Admin.Reminder.t()] | nil,
          visitorCount: [Gleanex.Admin.CountInfo.t()] | nil
        }

  defstruct [
    :candidateVerifiers,
    :document,
    :expirationTs,
    :lastReminder,
    :lastVerificationTs,
    :lastVerifier,
    :reminders,
    :visitorCount
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      candidateVerifiers: [{Gleanex.Admin.Person, :t}],
      document: {Gleanex.Admin.Document, :t},
      expirationTs: :integer,
      lastReminder: {Gleanex.Admin.Reminder, :t},
      lastVerificationTs: :integer,
      lastVerifier: {Gleanex.Admin.Person, :t},
      reminders: [{Gleanex.Admin.Reminder, :t}],
      visitorCount: [{Gleanex.Admin.CountInfo, :t}]
    ]
  end
end
