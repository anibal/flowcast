defmodule Flowcast.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      FlowcastWeb.Telemetry,
      Flowcast.Repo,
      {DNSCluster, query: Application.get_env(:flowcast, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Flowcast.PubSub},
      # Start a worker by calling: Flowcast.Worker.start_link(arg)
      # {Flowcast.Worker, arg},
      # Start to serve requests, typically the last entry
      FlowcastWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Flowcast.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    FlowcastWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
