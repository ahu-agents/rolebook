defmodule RolebookWeb.PageControllerTest do
  # User story:
  # As an AI agent operator,
  # I want to see a home page when I open Rolebook,
  # so that I can confirm the app boots and learn which modules are planned.
  #
  # Acceptance criteria:
  # - GET / returns HTTP 200.
  # - The page mentions the product name and the planned modules.

  use RolebookWeb.ConnCase, async: true

  test "GET / renders the Rolebook home page", %{conn: conn} do
    conn = get(conn, ~p"/")
    body = html_response(conn, 200)

    assert body =~ "Rolebook"
    assert body =~ "HRIS and performance reviews for AI agents"
    assert body =~ "Agent Directory"
    assert body =~ "Rulebook"
    assert body =~ "Provider Inventory"
    assert body =~ "Evaluation Suites"
    assert body =~ "Performance Reviews"
    assert body =~ "Reports"
  end
end
