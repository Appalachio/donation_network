defmodule DonationNetwork.Needs.Donation do
  use Ecto.Schema
  import Ecto.Changeset

  alias DonationNetwork.Needs.Category

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "donations" do
    field :name, :string
    field :description, :string
    field :quantity, :integer, default: 1

    field :user_id, :binary_id
    many_to_many :categories, Category, join_through: "donation_categories", on_replace: :delete

    field :stale_at, :utc_datetime
    field :claimed_at, :utc_datetime
    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(donation, attrs, user_scope) do
    donation
    |> cast(attrs, [:name, :description, :quantity, :stale_at, :claimed_at])
    |> set_stale_at_datetime_if_empty()
    |> validate_required([:name, :quantity, :stale_at])
    |> put_change(:user_id, user_scope.user.id)
  end

  defp set_stale_at_datetime_if_empty(changeset) do
    case get_change(changeset, :stale_at) do
      nil -> put_change(changeset, :stale_at, default_stale_at())
      "" -> put_change(changeset, :stale_at, default_stale_at())
      _ -> changeset
    end
  end

  # The default stale at duration is 2 weeks in the future from when the donation was created.
  defp default_stale_at() do
    DateTime.utc_now() |> DateTime.shift(week: 2) |> DateTime.truncate(:second)
  end
end
