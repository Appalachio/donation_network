defmodule DonationNetworkWeb.CharityHTML do
  use DonationNetworkWeb, :html

  import DonationNetworkWeb.CategoryHTML

  embed_templates "charity_html/*"

  @doc """
  Renders a charity form.

  The form is defined in the template at
  charity_html/charity_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def charity_form(assigns)

  def user_opts(changeset) do
    existing_user_ids =
      changeset
      |> Ecto.Changeset.get_change(:users, [])
      |> Enum.map(& &1.data.id)

    for u <- DonationNetwork.Accounts.list_users(nil) do
      [key: u.email, value: u.id, selected: u.id in existing_user_ids]
    end
  end
end
