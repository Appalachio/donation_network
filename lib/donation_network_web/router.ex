defmodule DonationNetworkWeb.Router do
  use DonationNetworkWeb, :router

  import DonationNetworkWeb.UserAuth

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {DonationNetworkWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
    plug :fetch_current_scope_for_user
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  # Routes that require user authentication
  scope "/", DonationNetworkWeb do
    pipe_through [:browser, :require_authenticated_user]

    resources "/donations", DonationController, except: [:show, :index]
    resources "/categories", CategoryController, except: [:show, :index]
    resources "/charities", CharityController, except: [:show, :index]
  end

  # Routes that do not require user authentication
  scope "/", DonationNetworkWeb do
    pipe_through :browser

    get "/", DonationController, :index
    resources "/donations", DonationController, only: [:show, :index]
    resources "/categories", CategoryController, only: [:show, :index]
    resources "/charities", CharityController, only: [:show, :index]
  end

  # Other scopes may use custom stacks.
  # scope "/api", DonationNetworkWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:donation_network, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: DonationNetworkWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end

  ## Authentication routes

  scope "/", DonationNetworkWeb do
    pipe_through [:browser, :redirect_if_user_is_authenticated]

    get "/users/register", UserRegistrationController, :new
    post "/users/register", UserRegistrationController, :create
  end

  scope "/", DonationNetworkWeb do
    pipe_through [:browser, :require_authenticated_user]

    get "/users/settings", UserSettingsController, :edit
    put "/users/settings", UserSettingsController, :update
    get "/users/settings/confirm-email/:token", UserSettingsController, :confirm_email
  end

  scope "/", DonationNetworkWeb do
    pipe_through [:browser]

    get "/users/log-in", UserSessionController, :new
    get "/users/log-in/:token", UserSessionController, :confirm
    post "/users/log-in", UserSessionController, :create
    delete "/users/log-out", UserSessionController, :delete
  end
end
