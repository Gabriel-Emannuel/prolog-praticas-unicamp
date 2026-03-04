#!/usr/bin/env swipl

:- initialization(main, main).

% Achate (flatten) uma estrutura de listas aninhadas em uma lista simples.

achatar([], []).
achatar([H|T], R) :-
    is_list(H), !,
    achatar(H, H1),
    achatar(T, T1),
    append(H1, T1, R).
achatar([H|T], [H|R]) :- achatar(T, R).

main :-
    read(Lista),
    achatar(Lista, R),
    write(R),
    nl.
