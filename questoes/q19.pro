#!/usr/bin/env swipl

:- initialization(main, main).

% Determine se dois números inteiros positivos são coprimos (MDC igual a 1).

mdc(X, 0, X) :- X > 0.
mdc(X, Y, R) :- Y > 0, R1 is X mod Y, mdc(Y, R1, R).

coprimo(X, Y) :- mdc(X, Y, 1).

main :-
    read(X),
    read(Y),
    (coprimo(X, Y) -> write(true) ; write(false)),
    nl.
