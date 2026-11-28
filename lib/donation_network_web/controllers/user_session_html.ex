defmodule DonationNetworkWeb.UserSessionHTML do
  use DonationNetworkWeb, :html

  embed_templates "user_session_html/*"

  defp local_mail_adapter? do
    Application.get_env(:donation_network, DonationNetwork.Mailer)[:adapter] ==
      Swoosh.Adapters.Local
  end
end
