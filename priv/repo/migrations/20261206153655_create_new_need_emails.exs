defmodule DonationNetwork.Repo.Migrations.CreateNewNeedEmails do
  use Ecto.Migration

  def change do
    create table(:new_need_emails, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :subject, :text, null: false
      add :body, :text, null: false
      add :to, :text, null: false
      add :from, :text, null: false

      add :charity_id, references(:charities, on_delete: :nothing, type: :binary_id), null: false
      add :donation_id, references(:donations, on_delete: :nothing, type: :binary_id), null: false

      add :category_id, references(:categories, on_delete: :nothing, type: :binary_id),
        null: false

      timestamps(type: :utc_datetime)
    end

    create index(:new_need_emails, [:charity_id])
    create index(:new_need_emails, [:donation_id])
    create index(:new_need_emails, [:category_id])
  end
end
