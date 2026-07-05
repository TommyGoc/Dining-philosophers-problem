defmodule Example.Application do
  @moduledoc """
  Main application module that starts the dining philosophers simulation.
  """
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      # Define the main supervisor
      {Task, fn -> Diner.start() end}
    ]

    opts = [strategy: :one_for_one, name: Example.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
