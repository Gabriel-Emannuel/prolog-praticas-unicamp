#!/usr/bin/env swipl

:- initialization(main, main).

% Verifique se os elementos de uma lista de números estão em ordem crescente.

esta_ordenada([]).
esta_ordenada([_]).
esta_ordenada([X,Y|T]) :- X =< Y, esta_ordenada([Y|T]).

main :-
    read(Lista),
    (esta_ordenada(Lista) -> write(true) ; write(false)),
    nl.
