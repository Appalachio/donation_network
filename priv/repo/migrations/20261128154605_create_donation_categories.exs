defmodule DonationNetwork.Repo.Migrations.CreateDonationCategories do
  use Ecto.Migration

  def change do
    create table(:donation_categories, primary_key: false) do
      add :donation_id, references(:donations, on_delete: :delete_all, type: :binary_id)
      add :category_id, references(:categories, on_delete: :delete_all, type: :binary_id)
    end

    create index(:donation_categories, [:donation_id])
    create unique_index(:donation_categories, [:category_id, :donation_id])
  end
end
