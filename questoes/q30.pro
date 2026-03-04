#!/usr/bin/env swipl

:- initialization(main, main).

% Calcule a soma de todos os elementos de uma lista de números.

soma_lista([], 0).
soma_lista([H|T], S) :- soma_lista(T, S1), S is S1 + H.

main :-
    read(Lista),
    soma_lista(Lista, R),
    write(R),
    nl.
