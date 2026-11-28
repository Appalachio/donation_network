defmodule DonationNetworkWeb.CharityController do
  use DonationNetworkWeb, :controller

  alias DonationNetwork.Organizations
  alias DonationNetwork.Organizations.Charity

  def index(conn, _params) do
    charities = Organizations.list_charities(conn.assigns.current_scope)
    render(conn, :index, charities: charities)
  end

  def new(conn, _params) do
    changeset =
      Organizations.change_charity(conn.assigns.current_scope, %Charity{
        user_id: conn.assigns.current_scope.user.id
      })

    render(conn, :new, changeset: changeset)
  end

  def create(conn, %{"charity" => charity_params}) do
    case Organizations.create_charity(conn.assigns.current_scope, charity_params) do
      {:ok, charity} ->
        conn
        |> put_flash(:info, "Charity created successfully.")
        |> redirect(to: ~p"/charities/#{charity}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :new, changeset: changeset)
    end
  end

  def show(conn, %{"id" => id}) do
    charity = Organizations.get_charity!(conn.assigns.current_scope, id)
    render(conn, :show, charity: charity)
  end

  def edit(conn, %{"id" => id}) do
    charity = Organizations.get_charity!(conn.assigns.current_scope, id)
    changeset = Organizations.change_charity(conn.assigns.current_scope, charity)
    render(conn, :edit, charity: charity, changeset: changeset)
  end

  def update(conn, %{"id" => id, "charity" => charity_params}) do
    charity = Organizations.get_charity!(conn.assigns.current_scope, id)

    case Organizations.update_charity(conn.assigns.current_scope, charity, charity_params) do
      {:ok, charity} ->
        conn
        |> put_flash(:info, "Charity updated successfully.")
        |> redirect(to: ~p"/charities/#{charity}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :edit, charity: charity, changeset: changeset)
    end
  end

  def delete(conn, %{"id" => id}) do
    charity = Organizations.get_charity!(conn.assigns.current_scope, id)
    {:ok, _charity} = Organizations.delete_charity(conn.assigns.current_scope, charity)

    conn
    |> put_flash(:info, "Charity deleted successfully.")
    |> redirect(to: ~p"/charities")
  end
end
