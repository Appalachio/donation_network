defmodule DonationNetwork.Repo.Migrations.CreateDonations do
  use Ecto.Migration

  def change do
    create table(:donations, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :name, :text, null: false
      add :description, :text
      add :quantity, :integer, null: false, default: 1

      add :user_id, references(:users, type: :binary_id, on_delete: :delete_all), null: false

      add :stale_at, :utc_datetime, null: false
      add :claimed_at, :utc_datetime
      timestamps(type: :utc_datetime)
    end

    create index(:donations, [:user_id])
  end
end
