defmodule Gleanex.Admin.Customer do
  @moduledoc """
  Provides struct and type for a Customer
  """

  @type t :: %__MODULE__{
          company: Gleanex.Admin.Company.t(),
          contractAnnualRevenue: number | nil,
          documentCounts: map | nil,
          domains: [String.t()] | nil,
          id: String.t(),
          mergedCustomers: [Gleanex.Admin.Customer.t()] | nil,
          metadata: Gleanex.Admin.CustomerMetadata.t() | nil,
          notes: String.t() | nil,
          poc: [Gleanex.Admin.Person.t()] | nil,
          startDate: Date.t() | nil
        }

  defstruct [
    :company,
    :contractAnnualRevenue,
    :documentCounts,
    :domains,
    :id,
    :mergedCustomers,
    :metadata,
    :notes,
    :poc,
    :startDate
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      company: {Gleanex.Admin.Company, :t},
      contractAnnualRevenue: {:number, "double"},
      documentCounts: :map,
      domains: [:string],
      id: :string,
      mergedCustomers: [{Gleanex.Admin.Customer, :t}],
      metadata: {Gleanex.Admin.CustomerMetadata, :t},
      notes: :string,
      poc: [{Gleanex.Admin.Person, :t}],
      startDate: {:string, "date"}
    ]
  end
end
