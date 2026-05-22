defmodule Rolebook.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      RolebookWeb.Telemetry,
      Rolebook.Repo,
      {DNSCluster, query: Application.get_env(:rolebook, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Rolebook.PubSub},
      RolebookWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: Rolebook.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    RolebookWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
