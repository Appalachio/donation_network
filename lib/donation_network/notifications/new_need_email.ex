defmodule DonationNetwork.Notifications.NewNeedEmail do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "new_need_emails" do
    field :subject, :string
    field :body, :string
    field :to, :string
    field :from, :string
    field :charity_id, :binary_id
    field :donation_id, :binary_id
    field :category_id, :binary_id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(new_need_email, attrs) do
    new_need_email
    |> cast(attrs, [:subject, :body, :to, :from, :charity_id, :donation_id, :category_id])
    |> validate_required([:subject, :body, :to, :from])
  end
end
