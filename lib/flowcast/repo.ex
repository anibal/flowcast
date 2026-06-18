defmodule Flowcast.Repo do
  use Ecto.Repo,
    otp_app: :flowcast,
    adapter: Ecto.Adapters.Postgres
end
