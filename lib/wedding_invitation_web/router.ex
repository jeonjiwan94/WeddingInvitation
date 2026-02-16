defmodule WeddingInvitationWeb.Router do
  use WeddingInvitationWeb, :router

  import Phoenix.LiveView.Router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {WeddingInvitationWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", WeddingInvitationWeb do
    pipe_through :browser

    live "/", LandingLive, :index
    # 만약 기존 home 페이지도 살리고 싶으면 경로를 바꾸세요:
    # get "/home", PageController, :home
  end

  if Application.compile_env(:wedding_invitation, :dev_routes) do
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      # 필요하면 주석 해제
      # live_dashboard "/dashboard", metrics: WeddingInvitationWeb.Telemetry
      # forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
