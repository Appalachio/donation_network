defmodule DonationNetworkWeb.CategoryHTML do
  use DonationNetworkWeb, :html

  embed_templates "category_html/*"

  @doc """
  Renders a category form.

  The form is defined in the template at
  category_html/category_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def category_form(assigns)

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
