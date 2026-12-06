defmodule DonationNetwork.NotificationsTest do
  use DonationNetwork.DataCase

  alias DonationNetwork.Notifications

  describe "new_need_emails" do
    alias DonationNetwork.Notifications.NewNeedEmail

    import DonationNetwork.NotificationsFixtures

    @invalid_attrs %{body: nil, to: nil, from: nil, subject: nil}

    test "list_new_need_emails/0 returns all new_need_emails" do
      new_need_email = new_need_email_fixture()
      assert Notifications.list_new_need_emails() == [new_need_email]
    end

    test "get_new_need_email!/1 returns the new_need_email with given id" do
      new_need_email = new_need_email_fixture()
      assert Notifications.get_new_need_email!(new_need_email.id) == new_need_email
    end

    test "create_new_need_email/1 with valid data creates a new_need_email" do
      valid_attrs = %{
        body: "some body",
        to: "some to",
        from: "some from",
        subject: "some subject"
      }

      assert {:ok, %NewNeedEmail{} = new_need_email} =
               Notifications.create_new_need_email(valid_attrs)

      assert new_need_email.body == "some body"
      assert new_need_email.to == "some to"
      assert new_need_email.from == "some from"
      assert new_need_email.subject == "some subject"
    end

    test "create_new_need_email/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Notifications.create_new_need_email(@invalid_attrs)
    end

    test "update_new_need_email/2 with valid data updates the new_need_email" do
      new_need_email = new_need_email_fixture()

      update_attrs = %{
        body: "some updated body",
        to: "some updated to",
        from: "some updated from",
        subject: "some updated subject"
      }

      assert {:ok, %NewNeedEmail{} = new_need_email} =
               Notifications.update_new_need_email(new_need_email, update_attrs)

      assert new_need_email.body == "some updated body"
      assert new_need_email.to == "some updated to"
      assert new_need_email.from == "some updated from"
      assert new_need_email.subject == "some updated subject"
    end

    test "update_new_need_email/2 with invalid data returns error changeset" do
      new_need_email = new_need_email_fixture()

      assert {:error, %Ecto.Changeset{}} =
               Notifications.update_new_need_email(new_need_email, @invalid_attrs)

      assert new_need_email == Notifications.get_new_need_email!(new_need_email.id)
    end

    test "delete_new_need_email/1 deletes the new_need_email" do
      new_need_email = new_need_email_fixture()
      assert {:ok, %NewNeedEmail{}} = Notifications.delete_new_need_email(new_need_email)

      assert_raise Ecto.NoResultsError, fn ->
        Notifications.get_new_need_email!(new_need_email.id)
      end
    end

    test "change_new_need_email/1 returns a new_need_email changeset" do
      new_need_email = new_need_email_fixture()
      assert %Ecto.Changeset{} = Notifications.change_new_need_email(new_need_email)
    end
  end
end
