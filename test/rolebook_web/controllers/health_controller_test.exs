defmodule RolebookWeb.HealthControllerTest do
  # User story:
  # As a developer/operator,
  # I want a health endpoint at /health,
  # so that orchestration and uptime tools can verify the app is running.
  #
  # Acceptance criteria:
  # - GET /health returns HTTP 200.
  # - The body is JSON with {"status":"ok","app":"rolebook"}.
  # - The test does not make any external network calls.

  use RolebookWeb.ConnCase, async: true

  test "GET /health returns ok status as JSON", %{conn: conn} do
    conn = get(conn, ~p"/health")

    assert json_response(conn, 200) == %{"status" => "ok", "app" => "rolebook"}
  end
end
