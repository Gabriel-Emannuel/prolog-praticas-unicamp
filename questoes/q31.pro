#!/usr/bin/env swipl

:- initialization(main, main).

% Determine os fatores primos de um número inteiro positivo.

fatores_primos(N, R) :- fatores_primos_aux(N, 2, R).

fatores_primos_aux(1, _, []).
fatores_primos_aux(N, D, [D|R]) :-
    N > 1,
    N mod D =:= 0, !,
    N1 is N // D,
    fatores_primos_aux(N1, D, R).
fatores_primos_aux(N, D, R) :-
    N > 1,
    D1 is D + 1,
    fatores_primos_aux(N, D1, R).

main :-
    read(N),
    fatores_primos(N, R),
    write(R),
    nl.
