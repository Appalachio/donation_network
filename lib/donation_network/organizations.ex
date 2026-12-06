defmodule DonationNetwork.Organizations do
  @moduledoc """
  The Organizations context.
  """

  import Ecto.Query, warn: false
  alias DonationNetwork.Repo

  alias DonationNetwork.Organizations.Charity
  import DonationNetwork.Needs
  import DonationNetwork.Accounts
  alias DonationNetwork.Accounts.Scope

  @doc """
  Subscribes to scoped notifications about any charity changes.

  The broadcasted messages match the pattern:

    * {:created, %Charity{}}
    * {:updated, %Charity{}}
    * {:deleted, %Charity{}}

  """
  def subscribe_charities(%Scope{} = scope) do
    key = scope.user.id

    Phoenix.PubSub.subscribe(DonationNetwork.PubSub, "user:#{key}:charities")
  end

  defp broadcast_charity(%Scope{} = scope, message) do
    key = scope.user.id

    Phoenix.PubSub.broadcast(DonationNetwork.PubSub, "user:#{key}:charities", message)
  end

  @doc """
  Returns the list of charities.

  ## Examples

      iex> list_charities(scope)
      [%Charity{}, ...]

  """
  def list_charities(nil) do
    Repo.all(Charity)
  end

  def list_charities(%Scope{} = _scope) do
    Repo.all(Charity)
  end

  @doc """
  Gets a single charity.

  Raises `Ecto.NoResultsError` if the Charity does not exist.

  ## Examples

      iex> get_charity!(scope, 123)
      %Charity{}

      iex> get_charity!(scope, 456)
      ** (Ecto.NoResultsError)

  """
  def get_charity!(nil, id) do
    Charity
    |> Repo.get_by!(id: id)
    |> Repo.preload([:categories, :users])
  end

  def get_charity!(%Scope{} = _scope, id) do
    Charity
    |> Repo.get_by!(id: id)
    |> Repo.preload([:categories, :users])
  end

  def get_charities_by_need(needs) do
    category_ids = Enum.map(needs, & &1.id)

    from(c in Charity,
      join: category in assoc(c, :categories),
      where: category.id in ^category_ids,
      distinct: true
    )
    |> Repo.all()
    |> Repo.preload(:categories)
  end

  @doc """
  Creates a charity.

  ## Examples

      iex> create_charity(scope, %{field: value})
      {:ok, %Charity{}}

      iex> create_charity(scope, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_charity(%Scope{} = scope, attrs) do
    with {:ok, charity = %Charity{}} <-
           change_charity(scope, %Charity{}, attrs)
           |> Repo.insert() do
      broadcast_charity(scope, {:created, charity})
      {:ok, charity}
    end
  end

  @doc """
  Updates a charity.

  ## Examples

      iex> update_charity(scope, charity, %{field: new_value})
      {:ok, %Charity{}}

      iex> update_charity(scope, charity, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_charity(%Scope{} = scope, %Charity{} = charity, attrs) do
    true = charity.user_id == scope.user.id

    with {:ok, charity = %Charity{}} <-
           change_charity(scope, charity, attrs)
           |> Repo.update() do
      broadcast_charity(scope, {:updated, charity})
      {:ok, charity}
    end
  end

  @doc """
  Deletes a charity.

  ## Examples

      iex> delete_charity(scope, charity)
      {:ok, %Charity{}}

      iex> delete_charity(scope, charity)
      {:error, %Ecto.Changeset{}}

  """
  def delete_charity(%Scope{} = scope, %Charity{} = charity) do
    true = charity.user_id == scope.user.id

    with {:ok, charity = %Charity{}} <-
           Repo.delete(charity) do
      broadcast_charity(scope, {:deleted, charity})
      {:ok, charity}
    end
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking charity changes.

  ## Examples

      iex> change_charity(scope, charity)
      %Ecto.Changeset{data: %Charity{}}

  """
  def change_charity(%Scope{} = scope, %Charity{} = charity, attrs \\ %{}) do
    categories = list_categories_by_id(attrs["category_ids"])
    users = list_users_by_id(attrs["user_ids"])

    charity
    |> Repo.preload([:categories, :users])
    |> Charity.changeset(attrs, scope)
    |> Ecto.Changeset.put_assoc(:categories, categories)
    |> Ecto.Changeset.put_assoc(:users, users)
  end
end
