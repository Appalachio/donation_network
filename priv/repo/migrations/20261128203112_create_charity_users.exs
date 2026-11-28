defmodule DonationNetwork.Repo.Migrations.CreateCharityUsers do
  use Ecto.Migration

  def change do
    create table(:charity_users, primary_key: false) do
      add :charity_id, references(:charities, on_delete: :delete_all, type: :binary_id)
      add :user_id, references(:users, on_delete: :delete_all, type: :binary_id)
    end

    create index(:charity_users, [:charity_id])
    create unique_index(:charity_users, [:user_id, :charity_id])
  end
end
