#!/usr/bin/env swipl

:- initialization(main, main).

% Remova o K-ésimo elemento de uma lista, retornando o elemento removido e a lista resultante.

remover_k(null, [], _, []).
remover_k(H, [H|T], 1, T).
remover_k(X, [H|T], K, [H|R]) :- K > 1, K1 is K - 1, remover_k(X, T, K1, R).

main :-
    read(Lista),
    read(K),
    remover_k(X, Lista, K, R),
    write(X),
    nl,
    write(R),
    nl.
