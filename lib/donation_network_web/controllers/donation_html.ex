defmodule DonationNetworkWeb.DonationHTML do
  use DonationNetworkWeb, :html

  embed_templates "donation_html/*"

  @doc """
  Renders a donation form.

  The form is defined in the template at
  donation_html/donation_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def donation_form(assigns)

  def category_opts(changeset) do
    existing_category_ids =
      changeset
      |> Ecto.Changeset.get_change(:categories, [])
      |> Enum.map(& &1.data.id)

    for c <- DonationNetwork.Needs.list_categories(nil) do
      [key: c.name, value: c.id, selected: c.id in existing_category_ids]
    end
  end
end
