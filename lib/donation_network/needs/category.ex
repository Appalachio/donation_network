defmodule DonationNetwork.Needs.Category do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "categories" do
    field :name, :string
    field :description, :string

    field :user_id, :binary_id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(category, attrs, user_scope) do
    category
    |> cast(attrs, [:name, :description])
    |> validate_required([:name])
    |> unique_constraint(:name)
    |> put_change(:user_id, user_scope.user.id)
  end

  defimpl String.Chars, for: DonationNetwork.Needs.Category do
    def to_string(category), do: category.name
  end
end
