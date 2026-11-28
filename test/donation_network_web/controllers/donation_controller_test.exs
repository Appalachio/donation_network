defmodule DonationNetworkWeb.DonationControllerTest do
  use DonationNetworkWeb.ConnCase

  import DonationNetwork.NeedsFixtures

  @create_attrs %{
    name: "some name",
    description: "some description",
    quantity: 42,
    stale_at: ~U[2026-11-27 15:12:00Z],
    claimed_at: ~U[2026-11-27 15:12:00Z]
  }
  @update_attrs %{
    name: "some updated name",
    description: "some updated description",
    quantity: 43,
    stale_at: ~U[2026-11-28 15:12:00Z],
    claimed_at: ~U[2026-11-28 15:12:00Z]
  }
  @invalid_attrs %{name: nil, description: nil, quantity: nil, stale_at: nil, claimed_at: nil}

  setup :register_and_log_in_user

  describe "index" do
    test "lists all donations", %{conn: conn} do
      conn = get(conn, ~p"/donations")
      assert html_response(conn, 200) =~ "Listing Donations"
    end
  end

  describe "new donation" do
    test "renders form", %{conn: conn} do
      conn = get(conn, ~p"/donations/new")
      assert html_response(conn, 200) =~ "New Donation"
    end
  end

  describe "create donation" do
    test "redirects to show when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/donations", donation: @create_attrs)

      assert %{id: id} = redirected_params(conn)
      assert redirected_to(conn) == ~p"/donations/#{id}"

      conn = get(conn, ~p"/donations/#{id}")
      assert html_response(conn, 200) =~ "Donation #{id}"
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/donations", donation: @invalid_attrs)
      assert html_response(conn, 200) =~ "New Donation"
    end
  end

  describe "edit donation" do
    setup [:create_donation]

    test "renders form for editing chosen donation", %{conn: conn, donation: donation} do
      conn = get(conn, ~p"/donations/#{donation}/edit")
      assert html_response(conn, 200) =~ "Edit Donation"
    end
  end

  describe "update donation" do
    setup [:create_donation]

    test "redirects when data is valid", %{conn: conn, donation: donation} do
      conn = put(conn, ~p"/donations/#{donation}", donation: @update_attrs)
      assert redirected_to(conn) == ~p"/donations/#{donation}"

      conn = get(conn, ~p"/donations/#{donation}")
      assert html_response(conn, 200) =~ "some updated name"
    end

    test "renders errors when data is invalid", %{conn: conn, donation: donation} do
      conn = put(conn, ~p"/donations/#{donation}", donation: @invalid_attrs)
      assert html_response(conn, 200) =~ "Edit Donation"
    end
  end

  describe "delete donation" do
    setup [:create_donation]

    test "deletes chosen donation", %{conn: conn, donation: donation} do
      conn = delete(conn, ~p"/donations/#{donation}")
      assert redirected_to(conn) == ~p"/donations"

      assert_error_sent 404, fn ->
        get(conn, ~p"/donations/#{donation}")
      end
    end
  end

  defp create_donation(%{scope: scope}) do
    donation = donation_fixture(scope)

    %{donation: donation}
  end
end
