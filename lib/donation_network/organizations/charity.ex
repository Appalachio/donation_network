defmodule DonationNetwork.Organizations.Charity do
  use Ecto.Schema
  import Ecto.Changeset

  alias DonationNetwork.Needs.Category
  alias DonationNetwork.Accounts.User

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "charities" do
    field :name, :string
    field :description, :string
    field :contact_email, :string

    field :user_id, :binary_id
    many_to_many :categories, Category, join_through: "charity_categories", on_replace: :delete
    many_to_many :users, User, join_through: "charity_users", on_replace: :delete

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(charity, attrs, user_scope) do
    charity
    |> cast(attrs, [:name, :description, :contact_email])
    |> validate_required([:name, :contact_email])
    |> unique_constraint(:name)
    |> put_change(:user_id, user_scope.user.id)
  end
end
