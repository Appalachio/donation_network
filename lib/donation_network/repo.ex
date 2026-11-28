defmodule DonationNetwork.Repo do
  use Ecto.Repo,
    otp_app: :donation_network,
    adapter: Ecto.Adapters.Postgres
end
