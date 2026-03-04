#!/usr/bin/env swipl

:- initialization(main, main).

% Encontre o K-ésimo elemento de uma lista (considerando índice 1 para o primeiro).

elemento_k(_, 0, null).
elemento_k([], _, null).
elemento_k([H|_], 1, H).
elemento_k([_|T], K, X) :- K > 1, K1 is K - 1, elemento_k(T, K1, X).

main :-
    read(Lista),
    read(K),
    elemento_k(Lista, K, X),
    write(X),
    nl.
