defmodule DonationNetwork.Repo.Migrations.CreateCharityCategories do
  use Ecto.Migration

  def change do
    create table(:charity_categories, primary_key: false) do
      add :charity_id, references(:charities, on_delete: :delete_all, type: :binary_id)
      add :category_id, references(:categories, on_delete: :delete_all, type: :binary_id)
    end

    create index(:charity_categories, [:charity_id])
    create unique_index(:charity_categories, [:category_id, :charity_id])
  end
end
