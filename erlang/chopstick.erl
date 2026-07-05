-module(chopstick).
-export([free/0]).

%Free est etat Initial Baguette
%Si la Baguette est dans etat Free, alors elle attends etre prise par un Philosophe
%Une fois prise, elle entre dans etat Taken qui est associe au Philosophe
%Le Philosophe peut etre importe lequel ayant acces a la Baguette
free() ->
    receive
        {Philo,{pick}} ->
            Philo!(self(),{ok}),
            taken(Philo)
    end.

%Si la Baguette est dans etat Taken, alors elle attends que le Philosophe qui a prise la repose
%Une fois repose, elle sort de etat Taken et retourne dans etat Free
taken(Philo) ->
    receive
        {Philo,{drop}} ->
            free()
    end.
