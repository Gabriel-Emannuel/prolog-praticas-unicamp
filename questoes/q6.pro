#!/usr/bin/env swipl

:- initialization(main, main).

% Descubra se uma lista é um palíndromo (pode ser lida igual de trás para frente).

inverter([], []).
inverter([H|T], R) :- inverter(T, RT), append(RT, [H], R).

palindromo(Lista) :- inverter(Lista, Lista).

main :-
    read(Lista),
    (palindromo(Lista) -> write(true) ; write(false)),
    nl.
