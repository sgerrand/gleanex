defmodule Gleanex.Admin.AgentGuardrailsViolationFilters do
  @moduledoc """
  Provides struct and type for a AgentGuardrailsViolationFilters
  """

  @type t :: %__MODULE__{
          actionFilters: [String.t()] | nil,
          agentFilters: [String.t()] | nil,
          assigneeFilters: [String.t()] | nil,
          fabricClientAppFilters: [String.t()] | nil,
          fabricOauthClientFilters: [String.t()] | nil,
          policyFilters: [String.t()] | nil,
          severityFilters: [String.t()] | nil,
          sourceFilters: [String.t()] | nil,
          statusFilters: [String.t()] | nil,
          timeFilter: Gleanex.Admin.AgentGuardrailsViolationFiltersTimeFilter.t() | nil,
          userFilters: [String.t()] | nil
        }

  defstruct [
    :actionFilters,
    :agentFilters,
    :assigneeFilters,
    :fabricClientAppFilters,
    :fabricOauthClientFilters,
    :policyFilters,
    :severityFilters,
    :sourceFilters,
    :statusFilters,
    :timeFilter,
    :userFilters
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      actionFilters: [:string],
      agentFilters: [:string],
      assigneeFilters: [:string],
      fabricClientAppFilters: [:string],
      fabricOauthClientFilters: [:string],
      policyFilters: [:string],
      severityFilters: [:string],
      sourceFilters: [:string],
      statusFilters: [:string],
      timeFilter: {Gleanex.Admin.AgentGuardrailsViolationFiltersTimeFilter, :t},
      userFilters: [:string]
    ]
  end
end
