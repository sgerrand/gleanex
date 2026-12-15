defmodule Gleanex.Admin.CustomFieldData do
  @moduledoc """
  Provides struct and type for a CustomFieldData
  """

  @type t :: %__MODULE__{
          displayable: boolean,
          label: String.t(),
          values: [
            Gleanex.Admin.CustomFieldValueHyperlink.t()
            | Gleanex.Admin.CustomFieldValuePerson.t()
            | Gleanex.Admin.CustomFieldValueStr.t()
          ]
        }

  defstruct [:displayable, :label, :values]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      displayable: :boolean,
      label: :string,
      values: [
        union: [
          {Gleanex.Admin.CustomFieldValueHyperlink, :t},
          {Gleanex.Admin.CustomFieldValuePerson, :t},
          {Gleanex.Admin.CustomFieldValueStr, :t}
        ]
      ]
    ]
  end
end
