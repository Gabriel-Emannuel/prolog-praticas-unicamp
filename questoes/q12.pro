#!/usr/bin/env swipl

:- initialization(main, main).

% Extraia um trecho (slice) de uma lista, dados os índices de início e fim.

fatiar(Lista, I, J, R) :- fatiar_aux(Lista, I, J, 1, R).

fatiar_aux([], _, _, _, []).
fatiar_aux([H|T], I, J, K, [H|R]) :-
    K >= I, K =< J, !,
    K1 is K + 1,
    fatiar_aux(T, I, J, K1, R).
fatiar_aux([_|T], I, J, K, R) :-
    K1 is K + 1,
    fatiar_aux(T, I, J, K1, R).

main :-
    read(Lista),
    read(I),
    read(J),
    fatiar(Lista, I, J, R),
    write(R),
    nl.
