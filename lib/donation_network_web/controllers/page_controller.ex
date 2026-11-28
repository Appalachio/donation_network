defmodule DonationNetworkWeb.PageController do
  use DonationNetworkWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
