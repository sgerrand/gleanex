defmodule Gleanex.Platform.UsagePoolsResource do
  @moduledoc """
  Provides struct and type for a UsagePoolsResource
  """

  @type t :: %__MODULE__{
          capacity: Gleanex.Platform.UsagePoolCapacity.t(),
          departments: [Gleanex.Platform.UsageDepartmentPool.t()],
          grouping_mode: String.t(),
          idp_groups: [Gleanex.Platform.UsageIdpGroupPool.t()],
          pooled_budget_default_actions: [Gleanex.Platform.UsagePoolNotifyAction.t()] | nil
        }

  defstruct [:capacity, :departments, :grouping_mode, :idp_groups, :pooled_budget_default_actions]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      capacity: {Gleanex.Platform.UsagePoolCapacity, :t},
      departments: [{Gleanex.Platform.UsageDepartmentPool, :t}],
      grouping_mode: {:enum, ["DEPARTMENT", "IDP_GROUP"]},
      idp_groups: [{Gleanex.Platform.UsageIdpGroupPool, :t}],
      pooled_budget_default_actions: [{Gleanex.Platform.UsagePoolNotifyAction, :t}]
    ]
  end
end
