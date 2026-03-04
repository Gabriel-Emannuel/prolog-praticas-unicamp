#!/usr/bin/env swipl

:- initialization(main, main).

% Encontre o último elemento de uma lista.

ultimo([], null).
ultimo([X], X).
ultimo([_|T], Ultimo) :- ultimo(T, Ultimo).

main :-
    read(Lista),
    ultimo(Lista, Ultimo),
    write(Ultimo),
    nl.