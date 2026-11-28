defmodule DonationNetwork.OrganizationsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `DonationNetwork.Organizations` context.
  """

  @doc """
  Generate a unique charity name.
  """
  def unique_charity_name, do: "some name#{System.unique_integer([:positive])}"

  @doc """
  Generate a charity.
  """
  def charity_fixture(scope, attrs \\ %{}) do
    attrs =
      Enum.into(attrs, %{
        contact_email: "some contact_email",
        description: "some description",
        name: unique_charity_name()
      })

    {:ok, charity} = DonationNetwork.Organizations.create_charity(scope, attrs)
    charity
  end
end
