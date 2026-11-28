defmodule DonationNetwork.Needs do
  @moduledoc """
  The Needs context.
  """

  import Ecto.Query, warn: false
  alias DonationNetwork.Repo

  alias DonationNetwork.Needs.Donation
  alias DonationNetwork.Accounts.Scope

  @doc """
  Subscribes to scoped notifications about any donation changes.

  The broadcasted messages match the pattern:

    * {:created, %Donation{}}
    * {:updated, %Donation{}}
    * {:deleted, %Donation{}}

  """
  def subscribe_donations(%Scope{} = scope) do
    key = scope.user.id

    Phoenix.PubSub.subscribe(DonationNetwork.PubSub, "user:#{key}:donations")
  end

  defp broadcast_donation(%Scope{} = scope, message) do
    key = scope.user.id

    Phoenix.PubSub.broadcast(DonationNetwork.PubSub, "user:#{key}:donations", message)
  end

  @doc """
  Returns the list of donations.

  ## Examples

      iex> list_donations(scope)
      [%Donation{}, ...]

  """
  def list_donations(nil) do
    Repo.all(Donation)
  end

  def list_donations(%Scope{} = _scope) do
    Repo.all(Donation)
  end

  @doc """
  Gets a single donation.

  Raises `Ecto.NoResultsError` if the Donation does not exist.

  ## Examples

      iex> get_donation!(scope, 123)
      %Donation{}

      iex> get_donation!(scope, 456)
      ** (Ecto.NoResultsError)

  """
  def get_donation!(nil, id) do
    Repo.get_by!(Donation, id: id)
  end

  def get_donation!(%Scope{} = _scope, id) do
    Repo.get_by!(Donation, id: id)
  end

  @doc """
  Creates a donation.

  ## Examples

      iex> create_donation(scope, %{field: value})
      {:ok, %Donation{}}

      iex> create_donation(scope, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_donation(%Scope{} = scope, attrs) do
    with {:ok, donation = %Donation{}} <-
           %Donation{}
           |> Donation.changeset(attrs, scope)
           |> Repo.insert() do
      broadcast_donation(scope, {:created, donation})
      {:ok, donation}
    end
  end

  @doc """
  Updates a donation.

  ## Examples

      iex> update_donation(scope, donation, %{field: new_value})
      {:ok, %Donation{}}

      iex> update_donation(scope, donation, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_donation(%Scope{} = scope, %Donation{} = donation, attrs) do
    true = donation.user_id == scope.user.id

    with {:ok, donation = %Donation{}} <-
           donation
           |> Donation.changeset(attrs, scope)
           |> Repo.update() do
      broadcast_donation(scope, {:updated, donation})
      {:ok, donation}
    end
  end

  @doc """
  Deletes a donation.

  ## Examples

      iex> delete_donation(scope, donation)
      {:ok, %Donation{}}

      iex> delete_donation(scope, donation)
      {:error, %Ecto.Changeset{}}

  """
  def delete_donation(%Scope{} = scope, %Donation{} = donation) do
    true = donation.user_id == scope.user.id

    with {:ok, donation = %Donation{}} <-
           Repo.delete(donation) do
      broadcast_donation(scope, {:deleted, donation})
      {:ok, donation}
    end
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking donation changes.

  ## Examples

      iex> change_donation(scope, donation)
      %Ecto.Changeset{data: %Donation{}}

  """
  def change_donation(%Scope{} = scope, %Donation{} = donation, attrs \\ %{}) do
    true = donation.user_id == scope.user.id

    Donation.changeset(donation, attrs, scope)
  end
end
