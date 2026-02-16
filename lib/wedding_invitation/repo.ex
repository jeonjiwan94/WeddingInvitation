defmodule WeddingInvitation.Repo do
  use Ecto.Repo,
    otp_app: :wedding_invitation,
    adapter: Ecto.Adapters.Postgres
end
