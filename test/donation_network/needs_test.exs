defmodule DonationNetwork.NeedsTest do
  use DonationNetwork.DataCase

  alias DonationNetwork.Needs

  describe "donations" do
    alias DonationNetwork.Needs.Donation

    import DonationNetwork.AccountsFixtures, only: [user_scope_fixture: 0]
    import DonationNetwork.NeedsFixtures

    @invalid_attrs %{name: nil, description: nil, quantity: nil, stale_at: nil, claimed_at: nil}

    test "list_donations/1 returns all scoped donations" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      donation = donation_fixture(scope)
      other_donation = donation_fixture(other_scope)
      assert Needs.list_donations(scope) == [donation]
      assert Needs.list_donations(other_scope) == [other_donation]
    end

    test "get_donation!/2 returns the donation with given id" do
      scope = user_scope_fixture()
      donation = donation_fixture(scope)
      other_scope = user_scope_fixture()
      assert Needs.get_donation!(scope, donation.id) == donation
      assert_raise Ecto.NoResultsError, fn -> Needs.get_donation!(other_scope, donation.id) end
    end

    test "create_donation/2 with valid data creates a donation" do
      valid_attrs = %{
        name: "some name",
        description: "some description",
        quantity: 42,
        stale_at: ~U[2026-11-27 15:12:00Z],
        claimed_at: ~U[2026-11-27 15:12:00Z]
      }

      scope = user_scope_fixture()

      assert {:ok, %Donation{} = donation} = Needs.create_donation(scope, valid_attrs)
      assert donation.name == "some name"
      assert donation.description == "some description"
      assert donation.quantity == 42
      assert donation.stale_at == ~U[2026-11-27 15:12:00Z]
      assert donation.claimed_at == ~U[2026-11-27 15:12:00Z]
      assert donation.user_id == scope.user.id
    end

    test "create_donation/2 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      assert {:error, %Ecto.Changeset{}} = Needs.create_donation(scope, @invalid_attrs)
    end

    test "update_donation/3 with valid data updates the donation" do
      scope = user_scope_fixture()
      donation = donation_fixture(scope)

      update_attrs = %{
        name: "some updated name",
        description: "some updated description",
        quantity: 43,
        stale_at: ~U[2026-11-28 15:12:00Z],
        claimed_at: ~U[2026-11-28 15:12:00Z]
      }

      assert {:ok, %Donation{} = donation} = Needs.update_donation(scope, donation, update_attrs)
      assert donation.name == "some updated name"
      assert donation.description == "some updated description"
      assert donation.quantity == 43
      assert donation.stale_at == ~U[2026-11-28 15:12:00Z]
      assert donation.claimed_at == ~U[2026-11-28 15:12:00Z]
    end

    test "update_donation/3 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      donation = donation_fixture(scope)

      assert_raise MatchError, fn ->
        Needs.update_donation(other_scope, donation, %{})
      end
    end

    test "update_donation/3 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      donation = donation_fixture(scope)
      assert {:error, %Ecto.Changeset{}} = Needs.update_donation(scope, donation, @invalid_attrs)
      assert donation == Needs.get_donation!(scope, donation.id)
    end

    test "delete_donation/2 deletes the donation" do
      scope = user_scope_fixture()
      donation = donation_fixture(scope)
      assert {:ok, %Donation{}} = Needs.delete_donation(scope, donation)
      assert_raise Ecto.NoResultsError, fn -> Needs.get_donation!(scope, donation.id) end
    end

    test "delete_donation/2 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      donation = donation_fixture(scope)
      assert_raise MatchError, fn -> Needs.delete_donation(other_scope, donation) end
    end

    test "change_donation/2 returns a donation changeset" do
      scope = user_scope_fixture()
      donation = donation_fixture(scope)
      assert %Ecto.Changeset{} = Needs.change_donation(scope, donation)
    end
  end

  describe "categories" do
    alias DonationNetwork.Needs.Category

    import DonationNetwork.AccountsFixtures, only: [user_scope_fixture: 0]
    import DonationNetwork.NeedsFixtures

    @invalid_attrs %{name: nil, description: nil}

    test "list_categories/1 returns all scoped categories" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      category = category_fixture(scope)
      other_category = category_fixture(other_scope)
      assert Needs.list_categories(scope) == [category]
      assert Needs.list_categories(other_scope) == [other_category]
    end

    test "get_category!/2 returns the category with given id" do
      scope = user_scope_fixture()
      category = category_fixture(scope)
      other_scope = user_scope_fixture()
      assert Needs.get_category!(scope, category.id) == category
      assert_raise Ecto.NoResultsError, fn -> Needs.get_category!(other_scope, category.id) end
    end

    test "create_category/2 with valid data creates a category" do
      valid_attrs = %{name: "some name", description: "some description"}
      scope = user_scope_fixture()

      assert {:ok, %Category{} = category} = Needs.create_category(scope, valid_attrs)
      assert category.name == "some name"
      assert category.description == "some description"
      assert category.user_id == scope.user.id
    end

    test "create_category/2 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      assert {:error, %Ecto.Changeset{}} = Needs.create_category(scope, @invalid_attrs)
    end

    test "update_category/3 with valid data updates the category" do
      scope = user_scope_fixture()
      category = category_fixture(scope)
      update_attrs = %{name: "some updated name", description: "some updated description"}

      assert {:ok, %Category{} = category} = Needs.update_category(scope, category, update_attrs)
      assert category.name == "some updated name"
      assert category.description == "some updated description"
    end

    test "update_category/3 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      category = category_fixture(scope)

      assert_raise MatchError, fn ->
        Needs.update_category(other_scope, category, %{})
      end
    end

    test "update_category/3 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      category = category_fixture(scope)
      assert {:error, %Ecto.Changeset{}} = Needs.update_category(scope, category, @invalid_attrs)
      assert category == Needs.get_category!(scope, category.id)
    end

    test "delete_category/2 deletes the category" do
      scope = user_scope_fixture()
      category = category_fixture(scope)
      assert {:ok, %Category{}} = Needs.delete_category(scope, category)
      assert_raise Ecto.NoResultsError, fn -> Needs.get_category!(scope, category.id) end
    end

    test "delete_category/2 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      category = category_fixture(scope)
      assert_raise MatchError, fn -> Needs.delete_category(other_scope, category) end
    end

    test "change_category/2 returns a category changeset" do
      scope = user_scope_fixture()
      category = category_fixture(scope)
      assert %Ecto.Changeset{} = Needs.change_category(scope, category)
    end
  end
end
