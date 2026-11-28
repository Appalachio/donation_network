defmodule DonationNetwork.NeedsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `DonationNetwork.Needs` context.
  """

  @doc """
  Generate a donation.
  """
  def donation_fixture(scope, attrs \\ %{}) do
    attrs =
      Enum.into(attrs, %{
        claimed_at: ~U[2026-11-27 15:12:00Z],
        description: "some description",
        name: "some name",
        quantity: 42,
        stale_at: ~U[2026-11-27 15:12:00Z]
      })

    {:ok, donation} = DonationNetwork.Needs.create_donation(scope, attrs)
    donation
  end
end
