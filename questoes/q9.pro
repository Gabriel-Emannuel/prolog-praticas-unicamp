#!/usr/bin/env swipl

:- initialization(main, main).

% Duplique os elementos de uma lista.

duplicar([], []).
duplicar([H|T], [H,H|R]) :- duplicar(T, R).

main :-
    read(Lista),
    duplicar(Lista, R),
    write(R),
    nl.
