defmodule RolebookWeb.HealthController do
  use RolebookWeb, :controller

  def index(conn, _params) do
    json(conn, %{status: "ok", app: "rolebook"})
  end
end
