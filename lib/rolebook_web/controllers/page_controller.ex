defmodule RolebookWeb.PageController do
  use RolebookWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
