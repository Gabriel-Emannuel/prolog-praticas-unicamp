#!/usr/bin/env swipl

:- initialization(main, main).

% Remova todas as ocorrências de um elemento específico de uma lista.

remover_todos(_, [], []).
remover_todos(X, [X|T], R) :- !, remover_todos(X, T, R).
remover_todos(X, [H|T], [H|R]) :- remover_todos(X, T, R).

main :-
    read(Elem),
    read(Lista),
    remover_todos(Elem, Lista, R),
    write(R),
    nl.
