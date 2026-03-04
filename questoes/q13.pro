#!/usr/bin/env swipl

:- initialization(main, main).

% Rotacione uma lista N posições para a esquerda.

dividir(L, 0, [], L).
dividir([H|T], N, [H|L1], L2) :- N > 0, N1 is N - 1, dividir(T, N1, L1, L2).

rotacionar(Lista, N, R) :-
    length(Lista, Len),
    N1 is N mod Len,
    dividir(Lista, N1, L1, L2),
    append(L2, L1, R).

main :-
    read(Lista),
    read(N),
    rotacionar(Lista, N, R),
    write(R),
    nl.
