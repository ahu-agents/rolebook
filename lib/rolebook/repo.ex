defmodule Rolebook.Repo do
  use Ecto.Repo,
    otp_app: :rolebook,
    adapter: Ecto.Adapters.Postgres
end
