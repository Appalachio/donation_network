defmodule DonationNetworkWeb.DonationController do
  use DonationNetworkWeb, :controller

  alias DonationNetwork.Needs
  alias DonationNetwork.Needs.Donation

  def index(conn, _params) do
    donations = Needs.list_donations(conn.assigns.current_scope)
    render(conn, :index, donations: donations)
  end

  def new(conn, _params) do
    changeset =
      Needs.change_donation(conn.assigns.current_scope, %Donation{
        user_id: conn.assigns.current_scope.user.id
      })

    render(conn, :new, changeset: changeset)
  end

  def create(conn, %{"donation" => donation_params}) do
    case Needs.create_donation(conn.assigns.current_scope, donation_params) do
      {:ok, donation} ->
        conn
        |> put_flash(:info, "Donation created successfully.")
        |> redirect(to: ~p"/donations/#{donation}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :new, changeset: changeset)
    end
  end

  def show(conn, %{"id" => id}) do
    donation = Needs.get_donation!(conn.assigns.current_scope, id)
    render(conn, :show, donation: donation)
  end

  def edit(conn, %{"id" => id}) do
    donation = Needs.get_donation!(conn.assigns.current_scope, id)
    changeset = Needs.change_donation(conn.assigns.current_scope, donation)
    render(conn, :edit, donation: donation, changeset: changeset)
  end

  def update(conn, %{"id" => id, "donation" => donation_params}) do
    donation = Needs.get_donation!(conn.assigns.current_scope, id)

    case Needs.update_donation(conn.assigns.current_scope, donation, donation_params) do
      {:ok, donation} ->
        conn
        |> put_flash(:info, "Donation updated successfully.")
        |> redirect(to: ~p"/donations/#{donation}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :edit, donation: donation, changeset: changeset)
    end
  end

  def delete(conn, %{"id" => id}) do
    donation = Needs.get_donation!(conn.assigns.current_scope, id)
    {:ok, _donation} = Needs.delete_donation(conn.assigns.current_scope, donation)

    conn
    |> put_flash(:info, "Donation deleted successfully.")
    |> redirect(to: ~p"/donations")
  end
end
