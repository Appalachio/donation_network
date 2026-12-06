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
    Donation
    |> Repo.get_by!(id: id)
    |> Repo.preload(:categories)
  end

  def get_donation!(%Scope{} = _scope, id) do
    Donation
    |> Repo.get_by!(id: id)
    |> Repo.preload(:categories)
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
           change_donation(scope, %Donation{}, attrs)
           |> Repo.insert() do
      broadcast_donation(scope, {:created, donation})
      notify_charities_of_new_donation(donation)
      {:ok, donation}
    end
  end

  # TODO Change category to be a plural associations not singular.
  defp notify_charities_of_new_donation(%Donation{} = donation) do
    DonationNetwork.Organizations.get_charities_by_need(donation.categories)
    |> Enum.each(fn charity ->
      DonationNetwork.Notifications.send_new_need_email(
        charity,
        donation,
        hd(donation.categories)
      )
    end)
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
           change_donation(scope, donation, attrs)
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
    categories = list_categories_by_id(attrs["category_ids"])

    donation
    |> Repo.preload(:categories)
    |> Donation.changeset(attrs, scope)
    |> Ecto.Changeset.put_assoc(:categories, categories)
  end

  alias DonationNetwork.Needs.Category
  alias DonationNetwork.Accounts.Scope

  @doc """
  Subscribes to scoped notifications about any category changes.

  The broadcasted messages match the pattern:

    * {:created, %Category{}}
    * {:updated, %Category{}}
    * {:deleted, %Category{}}

  """
  def subscribe_categories(%Scope{} = scope) do
    key = scope.user.id

    Phoenix.PubSub.subscribe(DonationNetwork.PubSub, "user:#{key}:categories")
  end

  defp broadcast_category(%Scope{} = scope, message) do
    key = scope.user.id

    Phoenix.PubSub.broadcast(DonationNetwork.PubSub, "user:#{key}:categories", message)
  end

  @doc """
  Returns the list of categories.

  ## Examples

      iex> list_categories(scope)
      [%Category{}, ...]

  """
  def list_categories(nil) do
    Repo.all(Category)
  end

  def list_categories(%Scope{} = _scope) do
    Repo.all(Category)
  end

  def list_categories_by_id(nil), do: []

  def list_categories_by_id(category_ids) do
    Repo.all(from c in Category, where: c.id in ^category_ids)
  end

  @doc """
  Gets a single category.

  Raises `Ecto.NoResultsError` if the Category does not exist.

  ## Examples

      iex> get_category!(scope, 123)
      %Category{}

      iex> get_category!(scope, 456)
      ** (Ecto.NoResultsError)

  """
  def get_category!(nil, id) do
    Repo.get_by!(Category, id: id)
  end

  def get_category!(%Scope{} = _scope, id) do
    Repo.get_by!(Category, id: id)
  end

  @doc """
  Creates a category.

  ## Examples

      iex> create_category(scope, %{field: value})
      {:ok, %Category{}}

      iex> create_category(scope, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_category(%Scope{} = scope, attrs) do
    with {:ok, category = %Category{}} <-
           %Category{}
           |> Category.changeset(attrs, scope)
           |> Repo.insert() do
      broadcast_category(scope, {:created, category})
      {:ok, category}
    end
  end

  @doc """
  Updates a category.

  ## Examples

      iex> update_category(scope, category, %{field: new_value})
      {:ok, %Category{}}

      iex> update_category(scope, category, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_category(%Scope{} = scope, %Category{} = category, attrs) do
    true = category.user_id == scope.user.id

    with {:ok, category = %Category{}} <-
           category
           |> Category.changeset(attrs, scope)
           |> Repo.update() do
      broadcast_category(scope, {:updated, category})
      {:ok, category}
    end
  end

  @doc """
  Deletes a category.

  ## Examples

      iex> delete_category(scope, category)
      {:ok, %Category{}}

      iex> delete_category(scope, category)
      {:error, %Ecto.Changeset{}}

  """
  def delete_category(%Scope{} = scope, %Category{} = category) do
    true = category.user_id == scope.user.id

    with {:ok, category = %Category{}} <-
           Repo.delete(category) do
      broadcast_category(scope, {:deleted, category})
      {:ok, category}
    end
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking category changes.

  ## Examples

      iex> change_category(scope, category)
      %Ecto.Changeset{data: %Category{}}

  """
  def change_category(%Scope{} = scope, %Category{} = category, attrs \\ %{}) do
    true = category.user_id == scope.user.id

    Category.changeset(category, attrs, scope)
  end
end
