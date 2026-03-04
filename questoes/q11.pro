#!/usr/bin/env swipl

:- initialization(main, main).

% Divida uma lista em duas partes, onde o tamanho da primeira parte é dado pelo usuário.

dividir([], _, [], []).
dividir(L, 0, [], L).
dividir([H|T], N, [H|L1], L2) :- N > 0, N1 is N - 1, dividir(T, N1, L1, L2).

main :-
    read(Lista),
    read(N),
    dividir(Lista, N, L1, L2),
    write(L1),
    nl,
    write(L2),
    nl.
