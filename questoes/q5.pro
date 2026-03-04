#!/usr/bin/env swipl

:- initialization(main, main).

% Inverta a ordem dos elementos de uma lista.

inverter([], []).
inverter([H|T], R) :- inverter(T, RT), append(RT, [H], R).

main :-
    read(Lista),
    inverter(Lista, R),
    write(R),
    nl.
