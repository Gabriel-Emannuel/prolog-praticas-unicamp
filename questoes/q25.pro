#!/usr/bin/env swipl

:- initialization(main, main).

% Remova cada N-ésimo elemento de uma lista.

remover_cada(Lista, N, R) :- remover_cada_aux(Lista, N, 1, R).

remover_cada_aux([], _, _, []).
remover_cada_aux([_|T], N, N, R) :- !, remover_cada_aux(T, N, 1, R).
remover_cada_aux([H|T], N, K, [H|R]) :-
    K < N,
    K1 is K + 1,
    remover_cada_aux(T, N, K1, R).

main :-
    read(Lista),
    read(N),
    remover_cada(Lista, N, R),
    write(R),
    nl.
