defmodule DonationNetworkWeb.CharityControllerTest do
  use DonationNetworkWeb.ConnCase

  import DonationNetwork.OrganizationsFixtures

  @create_attrs %{
    name: "some name",
    description: "some description",
    contact_email: "some contact_email"
  }
  @update_attrs %{
    name: "some updated name",
    description: "some updated description",
    contact_email: "some updated contact_email"
  }
  @invalid_attrs %{name: nil, description: nil, contact_email: nil}

  setup :register_and_log_in_user

  describe "index" do
    test "lists all charities", %{conn: conn} do
      conn = get(conn, ~p"/charities")
      assert html_response(conn, 200) =~ "Listing Charities"
    end
  end

  describe "new charity" do
    test "renders form", %{conn: conn} do
      conn = get(conn, ~p"/charities/new")
      assert html_response(conn, 200) =~ "New Charity"
    end
  end

  describe "create charity" do
    test "redirects to show when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/charities", charity: @create_attrs)

      assert %{id: id} = redirected_params(conn)
      assert redirected_to(conn) == ~p"/charities/#{id}"

      conn = get(conn, ~p"/charities/#{id}")
      assert html_response(conn, 200) =~ "Charity #{id}"
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/charities", charity: @invalid_attrs)
      assert html_response(conn, 200) =~ "New Charity"
    end
  end

  describe "edit charity" do
    setup [:create_charity]

    test "renders form for editing chosen charity", %{conn: conn, charity: charity} do
      conn = get(conn, ~p"/charities/#{charity}/edit")
      assert html_response(conn, 200) =~ "Edit Charity"
    end
  end

  describe "update charity" do
    setup [:create_charity]

    test "redirects when data is valid", %{conn: conn, charity: charity} do
      conn = put(conn, ~p"/charities/#{charity}", charity: @update_attrs)
      assert redirected_to(conn) == ~p"/charities/#{charity}"

      conn = get(conn, ~p"/charities/#{charity}")
      assert html_response(conn, 200) =~ "some updated name"
    end

    test "renders errors when data is invalid", %{conn: conn, charity: charity} do
      conn = put(conn, ~p"/charities/#{charity}", charity: @invalid_attrs)
      assert html_response(conn, 200) =~ "Edit Charity"
    end
  end

  describe "delete charity" do
    setup [:create_charity]

    test "deletes chosen charity", %{conn: conn, charity: charity} do
      conn = delete(conn, ~p"/charities/#{charity}")
      assert redirected_to(conn) == ~p"/charities"

      assert_error_sent 404, fn ->
        get(conn, ~p"/charities/#{charity}")
      end
    end
  end

  defp create_charity(%{scope: scope}) do
    charity = charity_fixture(scope)

    %{charity: charity}
  end
end
