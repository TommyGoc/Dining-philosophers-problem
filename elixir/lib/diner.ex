defmodule Diner do
  @moduledoc """
  Initializes the dining philosophers simulation by creating
  chopsticks and philosophers.
  """

  def start do
    # Create chopsticks
    chop1 = Chopstick.start()
    chop2 = Chopstick.start()
    chop3 = Chopstick.start()
    chop4 = Chopstick.start()
    chop5 = Chopstick.start()

    # Create philosophers
    _philo1 = Philosopher.start(chop1, chop2, 1, 2000)
    _philo2 = Philosopher.start(chop2, chop3, 2, 2000)
    _philo3 = Philosopher.start(chop3, chop4, 3, 2000)
    _philo4 = Philosopher.start(chop4, chop5, 4, 2000)
    _philo5 = Philosopher.start(chop5, chop1, 5, 2000)
    :ok
  end
end
