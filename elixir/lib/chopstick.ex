defmodule Chopstick do
  @moduledoc """
  Represents a chopstick that can be picked up and dropped by philosophers.
  Each chopstick can be in either a free or taken state.
  """

  # Start the chopstick process in the free state
  def start do
    spawn(fn -> free() end)
  end

  # Free state - waiting to be picked up by any philosopher
  defp free do
    receive do
      {philosopher, {:pick}} ->
        send(philosopher, {self(), {:ok}})
        taken(philosopher)
    end
  end

  # Taken state - waiting for the philosopher who took it to drop it
  defp taken(philosopher) do
    receive do
      {^philosopher, {:drop}} ->
        free()
    end
  end
end
