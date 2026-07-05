-module(philosophe).
-export([loop/3]).

%Le Philosophe alterne entre Penser et Manger
%Il commence par penser un temps aleatoire puis prends la Baguette a sa Gauche
%Il pense a nouveau puis tente de prendre la Baguette a sa Droite
%Si la Baguette est disponible alors il mange puis quand il finit son bol il relache les Baguettes et recommence depuis debut
%Si la Baguette est indisponible alors apres un certain temps attente il lache la Baguette Gauche et recommence depuis debut
%Receive bloque le processus et fait comme un Wait, le processus attendant Message
%Si aucun Message le processus est Bloque
%Receive After sert a Timeout sur attente
%Apres Timeout, le processus passe a suite
%Receive After 0 sert a verifier si un Mesage est dans la Boite Aux Lettres/File Attente du processus et continuer de suite si aucun
loop(Left,Right,Id) ->
        timer:sleep(rand:uniform(500)),
        Left!{self(),{pick}},
        receive
            {Left,{ok}} -> ok
        end,
        io:format("Philisophe ~p a pris la baguette gauche ~n",[Id]),
        timer:sleep(rand:uniform(300)),
        Right!{self(),{pick}},
        receive
            {Right,{ok}} -> ok
        %After rand:uniform(1000) ->
        %    Left!{self(),{drop}},
        %    io:format("Philosophe ~p abandonne ~n",[Id]),
        %    Loop(Left,Right,Id)
        end,
        io:format("Philosophe ~p mange ~n",[Id]),
        timer:sleep(rand:uniform(1000)),
        Right!{self(),{drop}},
        Left!{self(),{drop}},
        loop(Left,Right,Id).
