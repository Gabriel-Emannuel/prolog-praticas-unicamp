#!/usr/bin/env swipl

:- initialization(main, main).

% Elimine elementos duplicados consecutivos de uma lista.

comprimir([], []).
comprimir([X], [X]).
comprimir([X,X|T], R) :- comprimir([X|T], R).
comprimir([X,Y|T], [X|R]) :- X \= Y, comprimir([Y|T], R).

main :-
    read(Lista),
    comprimir(Lista, R),
    write(R),
    nl.
