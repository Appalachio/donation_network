defmodule DonationNetworkWeb.DonationHTML do
  use DonationNetworkWeb, :html

  import DonationNetworkWeb.CategoryHTML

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
end
