defmodule Philosopher do
  @moduledoc """
  Represents a philosopher in the dining philosophers problem.
  Each philosopher alternates between thinking and eating.
  """

  @doc """
  Starts a philosopher process.

  This function receives the left and right chopsticks, the philosopher's id,
  and the time allowed until the philosopher starves.
  """
  def start(left, right, id, timeTilDeath) do
    spawn(fn -> loop(left, right, id, timeTilDeath, timeTilDeath) end)
  end

  defp loop(left, right, id, timeTilDeath, initialTimeTilDeath) do
    # Thinks for a random time
    # Process.sleep(Enum.random(100..600))

    start_time = :os.system_time(:millisecond)
    if timeTilDeath < 0 do
      IO.puts("Philosopher #{id} died of starvation. Shame on you...")
      raise("Philosopher #{id} died")
    end

    # Try to pick up left chopstick
    send(left, {self(), {:pick}})
    receive do
      {^left, {:ok}} -> :ok
        IO.puts("Philosopher #{id} picked up left chopstick")
    after
      timeTilDeath ->
        IO.puts("Philosopher #{id} died of starvation. Shame on you...")
        raise("Philosopher died")
    end

    # Think again briefly
    Process.sleep(Enum.random(1..300))

    current_time = :os.system_time(:millisecond)
    timeout = min(2000, timeTilDeath - (current_time - start_time))

    # Try to pick up right chopstick
    send(right, {self(), {:pick}})
    receive do
      {^right, {:ok}} -> :ok
      IO.puts("Philosopher #{id} is eating")
      # Eat for a random time
      # Process.sleep(Enum.random(200..1000))

      # Eat for 1000ms
      Process.sleep(1000)

      # Drop both chopsticks
      send(right, {self(), {:drop}})
      send(left, {self(), {:drop}})
      IO.puts("Philosopher #{id} dropped chopsticks")
      loop(left, right, id, initialTimeTilDeath, initialTimeTilDeath)
    after
      timeout ->
        IO.puts("Philosopher #{id} dropped left chopstick")
        send(left, { self(), {:drop}})
    end

    end_time = :os.system_time(:millisecond)

    # Repeat the cycle
    loop(left, right, id, timeTilDeath - (end_time - start_time), initialTimeTilDeath)
  end
end
