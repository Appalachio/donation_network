defmodule DonationNetwork.OrganizationsTest do
  use DonationNetwork.DataCase

  alias DonationNetwork.Organizations

  describe "charities" do
    alias DonationNetwork.Organizations.Charity

    import DonationNetwork.AccountsFixtures, only: [user_scope_fixture: 0]
    import DonationNetwork.OrganizationsFixtures

    @invalid_attrs %{name: nil, description: nil, contact_email: nil}

    test "list_charities/1 returns all scoped charities" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      charity = charity_fixture(scope)
      other_charity = charity_fixture(other_scope)
      assert Organizations.list_charities(scope) == [charity]
      assert Organizations.list_charities(other_scope) == [other_charity]
    end

    test "get_charity!/2 returns the charity with given id" do
      scope = user_scope_fixture()
      charity = charity_fixture(scope)
      other_scope = user_scope_fixture()
      assert Organizations.get_charity!(scope, charity.id) == charity

      assert_raise Ecto.NoResultsError, fn ->
        Organizations.get_charity!(other_scope, charity.id)
      end
    end

    test "create_charity/2 with valid data creates a charity" do
      valid_attrs = %{
        name: "some name",
        description: "some description",
        contact_email: "some contact_email"
      }

      scope = user_scope_fixture()

      assert {:ok, %Charity{} = charity} = Organizations.create_charity(scope, valid_attrs)
      assert charity.name == "some name"
      assert charity.description == "some description"
      assert charity.contact_email == "some contact_email"
      assert charity.user_id == scope.user.id
    end

    test "create_charity/2 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      assert {:error, %Ecto.Changeset{}} = Organizations.create_charity(scope, @invalid_attrs)
    end

    test "update_charity/3 with valid data updates the charity" do
      scope = user_scope_fixture()
      charity = charity_fixture(scope)

      update_attrs = %{
        name: "some updated name",
        description: "some updated description",
        contact_email: "some updated contact_email"
      }

      assert {:ok, %Charity{} = charity} =
               Organizations.update_charity(scope, charity, update_attrs)

      assert charity.name == "some updated name"
      assert charity.description == "some updated description"
      assert charity.contact_email == "some updated contact_email"
    end

    test "update_charity/3 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      charity = charity_fixture(scope)

      assert_raise MatchError, fn ->
        Organizations.update_charity(other_scope, charity, %{})
      end
    end

    test "update_charity/3 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      charity = charity_fixture(scope)

      assert {:error, %Ecto.Changeset{}} =
               Organizations.update_charity(scope, charity, @invalid_attrs)

      assert charity == Organizations.get_charity!(scope, charity.id)
    end

    test "delete_charity/2 deletes the charity" do
      scope = user_scope_fixture()
      charity = charity_fixture(scope)
      assert {:ok, %Charity{}} = Organizations.delete_charity(scope, charity)
      assert_raise Ecto.NoResultsError, fn -> Organizations.get_charity!(scope, charity.id) end
    end

    test "delete_charity/2 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      charity = charity_fixture(scope)
      assert_raise MatchError, fn -> Organizations.delete_charity(other_scope, charity) end
    end

    test "change_charity/2 returns a charity changeset" do
      scope = user_scope_fixture()
      charity = charity_fixture(scope)
      assert %Ecto.Changeset{} = Organizations.change_charity(scope, charity)
    end
  end
end
