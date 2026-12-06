defmodule DonationNetwork.NotificationsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `DonationNetwork.Notifications` context.
  """

  @doc """
  Generate a new_need_email.
  """
  def new_need_email_fixture(attrs \\ %{}) do
    {:ok, new_need_email} =
      attrs
      |> Enum.into(%{
        body: "some body",
        from: "some from",
        subject: "some subject",
        to: "some to"
      })
      |> DonationNetwork.Notifications.create_new_need_email()

    new_need_email
  end
end
