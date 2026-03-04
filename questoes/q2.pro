#!/usr/bin/env swipl

:- initialization(main, main).

% Encontre o penúltimo elemento de uma lista.

penultimo([], null).
penultimo([_], null).
penultimo([X, _], X).
penultimo([_|T], X) :- penultimo(T, X).

main :-
    read(Lista),
    penultimo(Lista, X),
    write(X),
    nl.
