defmodule DonationNetwork.Notifications do
  @moduledoc """
  The Notifications context.
  """

  import Ecto.Query, warn: false
  alias DonationNetwork.Repo

  alias DonationNetwork.Notifications.NewNeedEmail

  alias DonationNetwork.Organizations.Charity
  alias DonationNetwork.Needs.Donation
  alias DonationNetwork.Needs.Category

  import Swoosh.Email
  alias DonationNetwork.Mailer

  @doc """
  Returns the list of new_need_emails.

  ## Examples

      iex> list_new_need_emails()
      [%NewNeedEmail{}, ...]

  """
  def list_new_need_emails do
    Repo.all(NewNeedEmail)
  end

  @doc """
  Gets a single new_need_email.

  Raises `Ecto.NoResultsError` if the New need email does not exist.

  ## Examples

      iex> get_new_need_email!(123)
      %NewNeedEmail{}

      iex> get_new_need_email!(456)
      ** (Ecto.NoResultsError)

  """
  def get_new_need_email!(id), do: Repo.get!(NewNeedEmail, id)

  @doc """
  Creates a new_need_email.

  ## Examples

      iex> create_new_need_email(%{field: value})
      {:ok, %NewNeedEmail{}}

      iex> create_new_need_email(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_new_need_email(attrs) do
    %NewNeedEmail{}
    |> NewNeedEmail.changeset(attrs)
    |> Repo.insert()
  end

  # TODO Associate and store the Swoosh.Email object with the NewNeed Email. And then also the Postmark message id.
  defp create_new_need_swoosh_email(%NewNeedEmail{} = new_need_email) do
    new()
    |> to(new_need_email.to)
    |> Swoosh.Email.from({"Donation Network", new_need_email.from})
    |> subject(new_need_email.subject)
    |> text_body(new_need_email.body)
  end

  def send_new_need_email(%Charity{} = charity, %Donation{} = donation, %Category{} = category) do
    default_from_address = "no_reply@appalachio.com"

    default_subject =
      "Donation Network - A New Donation Was Posted in the \"#{category.name}\" Category"

    default_body =
      "A new donation has been posted to the Donation Network! View, and potentially claim, the donation on the website: #{DonationNetworkWeb.Endpoint.url()}/donations/#{donation.id}\n\nDonation Name: #{donation.name}\nCategories: #{Enum.join(donation.categories, ", ")}\nDescription: #{donation.description}"

    {:ok, new_need_email} =
      create_new_need_email(%{
        to: charity.contact_email,
        from: default_from_address,
        subject: default_subject,
        body: default_body,
        charity_id: charity.id,
        donation_id: donation.id,
        category_id: category.id
      })

    new_need_email
    |> create_new_need_swoosh_email()
    |> Mailer.deliver()
  end

  @doc """
  Updates a new_need_email.

  ## Examples

      iex> update_new_need_email(new_need_email, %{field: new_value})
      {:ok, %NewNeedEmail{}}

      iex> update_new_need_email(new_need_email, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_new_need_email(%NewNeedEmail{} = new_need_email, attrs) do
    new_need_email
    |> NewNeedEmail.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a new_need_email.

  ## Examples

      iex> delete_new_need_email(new_need_email)
      {:ok, %NewNeedEmail{}}

      iex> delete_new_need_email(new_need_email)
      {:error, %Ecto.Changeset{}}

  """
  def delete_new_need_email(%NewNeedEmail{} = new_need_email) do
    Repo.delete(new_need_email)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking new_need_email changes.

  ## Examples

      iex> change_new_need_email(new_need_email)
      %Ecto.Changeset{data: %NewNeedEmail{}}

  """
  def change_new_need_email(%NewNeedEmail{} = new_need_email, attrs \\ %{}) do
    NewNeedEmail.changeset(new_need_email, attrs)
  end
end
